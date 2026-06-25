import 'package:equatable/equatable.dart';

/// TransactionEntity represents the domain model of a transaction (earnings or withdrawals).
class TransactionEntity extends Equatable {
  final String id;
  final String title;
  final DateTime date;
  final double amount;
  final bool isWithdrawal;

  const TransactionEntity({
    required this.id,
    required this.title,
    required this.date,
    required this.amount,
    required this.isWithdrawal,
  });

  @override
  List<Object?> get props => [id, title, date, amount, isWithdrawal];
}
