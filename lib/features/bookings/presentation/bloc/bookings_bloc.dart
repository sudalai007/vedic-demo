import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/database_service.dart';
import '../../data/models/booking_model.dart';
import '../event/bookings_event.dart';
import '../state/bookings_state.dart';

/// BookingsBloc manages the list querying, debounced search filters, and tab metrics.
class BookingsBloc extends Bloc<BookingsEvent, BookingsState> {
  final DatabaseService _databaseService;

  BookingsBloc(this._databaseService) : super(const BookingsState()) {
    on<LoadBookingsEvent>(_onLoadBookings);
    on<SearchQueryChangedEvent>(_onSearchQueryChanged);
    on<FilterStatusChangedEvent>(_onFilterStatusChanged);
  }

  void _onLoadBookings(LoadBookingsEvent event, Emitter<BookingsState> emit) {
    emit(state.copyWith(status: BookingsStatus.loading));
    try {
      final all = _databaseService.getBookings();
      _filterAndEmit(all, state.searchQuery, state.statusFilter, emit);
    } catch (e) {
      emit(state.copyWith(status: BookingsStatus.error, errorMessage: e.toString()));
    }
  }

  void _onSearchQueryChanged(SearchQueryChangedEvent event, Emitter<BookingsState> emit) {
    _filterAndEmit(state.allBookings, event.query, state.statusFilter, emit);
  }

  void _onFilterStatusChanged(FilterStatusChangedEvent event, Emitter<BookingsState> emit) {
    _filterAndEmit(state.allBookings, state.searchQuery, event.statusFilter, emit);
  }

  void _filterAndEmit(
    List<BookingModel> bookings,
    String query,
    String filter,
    Emitter<BookingsState> emit,
  ) {
    // Total counts (excluding cancelled bookings)
    final allCount = bookings.where((b) => b.status != 'cancelled').length;
    final pendingCount = bookings.where((b) => b.status == 'pending').length;
    final confirmedCount = bookings.where((b) => b.status == 'confirmed').length;
    final completedCount = bookings.where((b) => b.status == 'completed').length;

    // Apply category filter
    var filtered = bookings.where((b) => b.status != 'cancelled').toList();
    if (filter != 'all') {
      filtered = filtered.where((b) => b.status.toLowerCase() == filter.toLowerCase()).toList();
    }

    // Apply search query filter
    if (query.isNotEmpty) {
      final cleanQuery = query.toLowerCase();
      filtered = filtered.where((b) =>
          b.customerName.toLowerCase().contains(cleanQuery) ||
          b.serviceName.toLowerCase().contains(cleanQuery)).toList();
    }

    emit(state.copyWith(
      status: BookingsStatus.success,
      allBookings: bookings,
      filteredBookings: filtered,
      searchQuery: query,
      statusFilter: filter,
      allCount: allCount,
      pendingCount: pendingCount,
      confirmedCount: confirmedCount,
      completedCount: completedCount,
    ));
  }
}
