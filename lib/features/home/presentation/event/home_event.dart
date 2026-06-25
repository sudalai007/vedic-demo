import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class LoadHomeDataEvent extends HomeEvent {}

class ToggleAvailabilityEvent extends HomeEvent {
  final bool isAvailable;

  const ToggleAvailabilityEvent(this.isAvailable);

  @override
  List<Object?> get props => [isAvailable];
}

class AcceptBookingEvent extends HomeEvent {
  final String bookingId;

  const AcceptBookingEvent(this.bookingId);

  @override
  List<Object?> get props => [bookingId];
}

class DeclineBookingEvent extends HomeEvent {
  final String bookingId;

  const DeclineBookingEvent(this.bookingId);

  @override
  List<Object?> get props => [bookingId];
}
