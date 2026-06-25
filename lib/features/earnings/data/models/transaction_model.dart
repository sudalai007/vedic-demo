import '../../domain/entities/transaction_entity.dart';

/// TransactionModel is the data model extending TransactionEntity, providing JSON map mapping.
class TransactionModel extends TransactionEntity {
  const TransactionModel({
    required super.id,
    required super.title,
    required super.date,
    required super.amount,
    required super.isWithdrawal,
  });

  factory TransactionModel.fromMap(Map<dynamic, dynamic> map) {
    return TransactionModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      date: DateTime.tryParse(map['date'] ?? '') ?? DateTime.now(),
      amount: (map['amount'] as num?)?.toDouble() ?? 0.0,
      isWithdrawal: map['isWithdrawal'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'date': date.toIso8601String(),
      'amount': amount,
      'isWithdrawal': isWithdrawal,
    };
  }
}
