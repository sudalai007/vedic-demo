import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/database_service.dart';
import '../../../../core/services/storage_service.dart';
import '../event/home_event.dart';
import '../state/home_state.dart';

/// HomeBloc coordinates the home dashboard page stats computations and requests management.
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final DatabaseService _databaseService;
  final StorageService _storageService;

  HomeBloc(this._databaseService, this._storageService) : super(const HomeState()) {
    on<LoadHomeDataEvent>(_onLoadHomeData);
    on<ToggleAvailabilityEvent>(_onToggleAvailability);
    on<AcceptBookingEvent>(_onAcceptBooking);
    on<DeclineBookingEvent>(_onDeclineBooking);
  }

  void _onLoadHomeData(LoadHomeDataEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      final isAvailable = _storageService.getAvailability();
      final bookings = _databaseService.getBookings();
      final transactions = _databaseService.getTransactions();

      final pendingRequests = bookings.where((b) => b.status == 'pending').toList();
      
      final totalBookings = bookings.length;
      final pendingCount = bookings.where((b) => b.status == 'pending').length;
      final completedCount = bookings.where((b) => b.status == 'completed').length;
      
      final totalEarnings = transactions
          .where((t) => !t.isWithdrawal)
          .fold(0.0, (sum, t) => sum + t.amount);

      emit(state.copyWith(
        status: HomeStatus.success,
        isAvailable: isAvailable,
        pendingRequests: pendingRequests,
        totalBookingsCount: totalBookings,
        pendingBookingsCount: pendingCount,
        completedBookingsCount: completedCount,
        totalEarnings: totalEarnings,
      ));
    } catch (e) {
      emit(state.copyWith(status: HomeStatus.error, errorMessage: e.toString()));
    }
  }

  void _reloadHomeData(Emitter<HomeState> emit) {
    final bookings = _databaseService.getBookings();
    final transactions = _databaseService.getTransactions();

    final pendingRequests = bookings.where((b) => b.status == 'pending').toList();
    
    final totalBookings = bookings.length;
    final pendingCount = bookings.where((b) => b.status == 'pending').length;
    final completedCount = bookings.where((b) => b.status == 'completed').length;
    
    final totalEarnings = transactions
        .where((t) => !t.isWithdrawal)
        .fold(0.0, (sum, t) => sum + t.amount);

    emit(state.copyWith(
      status: HomeStatus.success,
      pendingRequests: pendingRequests,
      totalBookingsCount: totalBookings,
      pendingBookingsCount: pendingCount,
      completedBookingsCount: completedCount,
      totalEarnings: totalEarnings,
    ));
  }

  Future<void> _onToggleAvailability(ToggleAvailabilityEvent event, Emitter<HomeState> emit) async {
    try {
      await _storageService.saveAvailability(event.isAvailable);
      emit(state.copyWith(isAvailable: event.isAvailable));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> _onAcceptBooking(AcceptBookingEvent event, Emitter<HomeState> emit) async {
    try {
      final bookings = _databaseService.getBookings();
      final index = bookings.indexWhere((b) => b.id == event.bookingId);
      if (index != -1) {
        final booking = bookings[index];
        final updatedBooking = booking.copyWith(status: 'confirmed');
        await _databaseService.saveBooking(updatedBooking);
        _reloadHomeData(emit);
      }
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> _onDeclineBooking(DeclineBookingEvent event, Emitter<HomeState> emit) async {
    try {
      final bookings = _databaseService.getBookings();
      final index = bookings.indexWhere((b) => b.id == event.bookingId);
      if (index != -1) {
        final booking = bookings[index];
        final updatedBooking = booking.copyWith(status: 'cancelled');
        await _databaseService.saveBooking(updatedBooking);
        _reloadHomeData(emit);
      }
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }
}
