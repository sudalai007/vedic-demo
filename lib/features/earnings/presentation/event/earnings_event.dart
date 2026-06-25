import 'package:equatable/equatable.dart';

abstract class EarningsEvent extends Equatable {
  const EarningsEvent();

  @override
  List<Object?> get props => [];
}

class LoadEarningsEvent extends EarningsEvent {}

class RequestWithdrawalEvent extends EarningsEvent {
  final double amount;

  const RequestWithdrawalEvent(this.amount);

  @override
  List<Object?> get props => [amount];
}
