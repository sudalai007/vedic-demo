import 'package:equatable/equatable.dart';
import '../../data/models/transaction_model.dart';

enum EarningsStatus { initial, loading, success, error }

class EarningsState extends Equatable {
  final EarningsStatus status;
  final List<TransactionModel> transactions;
  final double totalCredits;
  final double totalWithdrawals;
  final double netBalance;
  final Map<String, double> serviceDistribution;
  final String? errorMessage;

  const EarningsState({
    this.status = EarningsStatus.initial,
    this.transactions = const [],
    this.totalCredits = 0.0,
    this.totalWithdrawals = 0.0,
    this.netBalance = 0.0,
    this.serviceDistribution = const {},
    this.errorMessage,
  });

  EarningsState copyWith({
    EarningsStatus? status,
    List<TransactionModel>? transactions,
    double? totalCredits,
    double? totalWithdrawals,
    double? netBalance,
    Map<String, double>? serviceDistribution,
    String? errorMessage,
  }) {
    return EarningsState(
      status: status ?? this.status,
      transactions: transactions ?? this.transactions,
      totalCredits: totalCredits ?? this.totalCredits,
      totalWithdrawals: totalWithdrawals ?? this.totalWithdrawals,
      netBalance: netBalance ?? this.netBalance,
      serviceDistribution: serviceDistribution ?? this.serviceDistribution,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        transactions,
        totalCredits,
        totalWithdrawals,
        netBalance,
        serviceDistribution,
        errorMessage,
      ];
}
