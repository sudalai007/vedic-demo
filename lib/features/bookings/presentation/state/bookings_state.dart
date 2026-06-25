import 'package:equatable/equatable.dart';
import '../../data/models/booking_model.dart';

enum BookingsStatus { initial, loading, success, error }

class BookingsState extends Equatable {
  final BookingsStatus status;
  final List<BookingModel> allBookings;
  final List<BookingModel> filteredBookings;
  final String searchQuery;
  final String statusFilter;
  final int allCount;
  final int pendingCount;
  final int confirmedCount;
  final int completedCount;
  final String? errorMessage;

  const BookingsState({
    this.status = BookingsStatus.initial,
    this.allBookings = const [],
    this.filteredBookings = const [],
    this.searchQuery = '',
    this.statusFilter = 'all',
    this.allCount = 0,
    this.pendingCount = 0,
    this.confirmedCount = 0,
    this.completedCount = 0,
    this.errorMessage,
  });

  BookingsState copyWith({
    BookingsStatus? status,
    List<BookingModel>? allBookings,
    List<BookingModel>? filteredBookings,
    String? searchQuery,
    String? statusFilter,
    int? allCount,
    int? pendingCount,
    int? confirmedCount,
    int? completedCount,
    String? errorMessage,
  }) {
    return BookingsState(
      status: status ?? this.status,
      allBookings: allBookings ?? this.allBookings,
      filteredBookings: filteredBookings ?? this.filteredBookings,
      searchQuery: searchQuery ?? this.searchQuery,
      statusFilter: statusFilter ?? this.statusFilter,
      allCount: allCount ?? this.allCount,
      pendingCount: pendingCount ?? this.pendingCount,
      confirmedCount: confirmedCount ?? this.confirmedCount,
      completedCount: completedCount ?? this.completedCount,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        allBookings,
        filteredBookings,
        searchQuery,
        statusFilter,
        allCount,
        pendingCount,
        confirmedCount,
        completedCount,
        errorMessage,
      ];
}
