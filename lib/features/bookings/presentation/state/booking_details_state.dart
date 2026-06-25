import 'package:equatable/equatable.dart';
import '../../data/models/booking_model.dart';

enum BookingDetailsStatus { initial, loading, success, error }

class BookingDetailsState extends Equatable {
  final BookingDetailsStatus status;
  final BookingModel? booking;
  final String? errorMessage;

  const BookingDetailsState({
    this.status = BookingDetailsStatus.initial,
    this.booking,
    this.errorMessage,
  });

  BookingDetailsState copyWith({
    BookingDetailsStatus? status,
    BookingModel? booking,
    String? errorMessage,
  }) {
    return BookingDetailsState(
      status: status ?? this.status,
      booking: booking ?? this.booking,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, booking, errorMessage];
}
