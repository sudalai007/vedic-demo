import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/database_service.dart';
import '../../data/models/transaction_model.dart';
import '../event/earnings_event.dart';
import '../state/earnings_state.dart';

/// EarningsBloc computes transactions analytics, credit/debit balances, and processes withdrawals.
class EarningsBloc extends Bloc<EarningsEvent, EarningsState> {
  final DatabaseService _databaseService;

  EarningsBloc(this._databaseService) : super(const EarningsState()) {
    on<LoadEarningsEvent>(_onLoadEarnings);
    on<RequestWithdrawalEvent>(_onRequestWithdrawal);
  }

  void _onLoadEarnings(LoadEarningsEvent event, Emitter<EarningsState> emit) {
    emit(state.copyWith(status: EarningsStatus.loading));
    try {
      _loadData(emit);
    } catch (e) {
      emit(state.copyWith(status: EarningsStatus.error, errorMessage: e.toString()));
    }
  }

  void _loadData(Emitter<EarningsState> emit) {
    final transactions = _databaseService.getTransactions();

    // Calculate credits (earnings) and withdrawals (payouts)
    final totalCredits = transactions
        .where((t) => !t.isWithdrawal)
        .fold(0.0, (sum, t) => sum + t.amount);

    final totalWithdrawals = transactions
        .where((t) => t.isWithdrawal)
        .fold(0.0, (sum, t) => sum + t.amount);

    final netBalance = totalCredits - totalWithdrawals;

    // Calculate distribution by category
    double homam = 0.0;
    double pooja = 0.0;
    double griha = 0.0;
    double others = 0.0;

    for (var tx in transactions.where((t) => !t.isWithdrawal)) {
      final title = tx.title.toLowerCase();
      if (title.contains('homam')) {
        homam += tx.amount;
      } else if (title.contains('pooja')) {
        pooja += tx.amount;
      } else if (title.contains('griha') || title.contains('pravesh')) {
        griha += tx.amount;
      } else {
        others += tx.amount;
      }
    }

    final Map<String, double> distribution = {
      'Ganesh Homam': homam,
      'Pooja Services': pooja,
      'Griha Pravesh': griha,
      'Consultations/Others': others,
    };

    emit(state.copyWith(
      status: EarningsStatus.success,
      transactions: transactions..sort((a, b) => b.date.compareTo(a.date)), // Newest first
      totalCredits: totalCredits,
      totalWithdrawals: totalWithdrawals,
      netBalance: netBalance,
      serviceDistribution: distribution,
    ));
  }

  Future<void> _onRequestWithdrawal(RequestWithdrawalEvent event, Emitter<EarningsState> emit) async {
    if (state.netBalance < event.amount) {
      emit(state.copyWith(errorMessage: 'Insufficient balance to perform withdrawal.'));
      return;
    }

    try {
      final tx = TransactionModel(
        id: 'tx_w_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Basic Withdrawal',
        date: DateTime.now(),
        amount: event.amount,
        isWithdrawal: true,
      );
      await _databaseService.saveTransaction(tx);
      _loadData(emit);
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }
}
