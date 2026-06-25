import 'package:equatable/equatable.dart';

abstract class BookingDetailsEvent extends Equatable {
  const BookingDetailsEvent();

  @override
  List<Object?> get props => [];
}

class LoadBookingDetailsEvent extends BookingDetailsEvent {
  final String id;

  const LoadBookingDetailsEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class AcceptBookingDetailsEvent extends BookingDetailsEvent {}

class DeclineBookingDetailsEvent extends BookingDetailsEvent {}

class StartRitualDetailsEvent extends BookingDetailsEvent {}

class UpdateChecklistEvent extends BookingDetailsEvent {
  final bool isLocationVerified;
  final bool isMaterialsReady;

  const UpdateChecklistEvent({required this.isLocationVerified, required this.isMaterialsReady});

  @override
  List<Object?> get props => [isLocationVerified, isMaterialsReady];
}

class CompleteRitualDetailsEvent extends BookingDetailsEvent {
  final int durationMinutes;

  const CompleteRitualDetailsEvent(this.durationMinutes);

  @override
  List<Object?> get props => [durationMinutes];
}
