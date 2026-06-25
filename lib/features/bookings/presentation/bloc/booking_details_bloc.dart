import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/database_service.dart';
import '../../../earnings/data/models/transaction_model.dart';
import '../event/booking_details_event.dart';
import '../state/booking_details_state.dart';

/// BookingDetailsBloc coordinates the state transitions for a single booking item.
class BookingDetailsBloc
    extends Bloc<BookingDetailsEvent, BookingDetailsState> {
  final DatabaseService _databaseService;

  BookingDetailsBloc(this._databaseService)
    : super(const BookingDetailsState()) {
    on<LoadBookingDetailsEvent>(_onLoadBookingDetails);
    on<AcceptBookingDetailsEvent>(_onAcceptBookingDetails);
    on<DeclineBookingDetailsEvent>(_onDeclineBookingDetails);
    on<UpdateChecklistEvent>(_onUpdateChecklist);
    on<StartRitualDetailsEvent>(_onStartRitualDetails);
    on<CompleteRitualDetailsEvent>(_onCompleteRitualDetails);
  }

  void _onLoadBookingDetails(
    LoadBookingDetailsEvent event,
    Emitter<BookingDetailsState> emit,
  ) {
    emit(state.copyWith(status: BookingDetailsStatus.loading));
    try {
      final bookings = _databaseService.getBookings();
      final booking = bookings.firstWhere((b) => b.id == event.id);
      emit(
        state.copyWith(status: BookingDetailsStatus.success, booking: booking),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: BookingDetailsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onAcceptBookingDetails(
    AcceptBookingDetailsEvent event,
    Emitter<BookingDetailsState> emit,
  ) async {
    final booking = state.booking;
    if (booking == null) return;
    try {
      final updated = booking.copyWith(status: 'confirmed');
      await _databaseService.saveBooking(updated);
      emit(state.copyWith(booking: updated));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> _onDeclineBookingDetails(
    DeclineBookingDetailsEvent event,
    Emitter<BookingDetailsState> emit,
  ) async {
    final booking = state.booking;
    if (booking == null) return;
    try {
      final updated = booking.copyWith(status: 'cancelled');
      await _databaseService.saveBooking(updated);
      emit(state.copyWith(booking: updated));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> _onUpdateChecklist(
    UpdateChecklistEvent event,
    Emitter<BookingDetailsState> emit,
  ) async {
    final booking = state.booking;
    if (booking == null) return;
    try {
      final updated = booking.copyWith(
        isLocationVerified: event.isLocationVerified,
        isMaterialsReady: event.isMaterialsReady,
      );
      await _databaseService.saveBooking(updated);
      emit(state.copyWith(booking: updated));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> _onStartRitualDetails(
    StartRitualDetailsEvent event,
    Emitter<BookingDetailsState> emit,
  ) async {
    final booking = state.booking;
    if (booking == null) return;
    try {
      final updated = booking.copyWith(
        status: 'ongoing',
        isLocationVerified: true,
        isMaterialsReady: true,
      );
      await _databaseService.saveBooking(updated);
      emit(state.copyWith(booking: updated));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> _onCompleteRitualDetails(
    CompleteRitualDetailsEvent event,
    Emitter<BookingDetailsState> emit,
  ) async {
    final booking = state.booking;
    if (booking == null) return;
    try {
      final updated = booking.copyWith(
        status: 'completed',
        actualDurationMinutes: event.durationMinutes,
      );
      await _databaseService.saveBooking(updated);

      // Create and save payment transaction log to Earnings
      final tx = TransactionModel(
        id: 'tx_b_${booking.id}_${DateTime.now().millisecondsSinceEpoch}',
        title: '${booking.serviceName} payment',
        date: DateTime.now(),
        amount: booking.totalAmount,
        isWithdrawal: false,
      );
      await _databaseService.saveTransaction(tx);

      emit(state.copyWith(booking: updated));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }
}
