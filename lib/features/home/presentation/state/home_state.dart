import 'package:equatable/equatable.dart';
import '../../../../features/bookings/data/models/booking_model.dart';

enum HomeStatus { initial, loading, success, error }

class HomeState extends Equatable {
  final HomeStatus status;
  final List<BookingModel> pendingRequests;
  final bool isAvailable;
  final int totalBookingsCount;
  final int pendingBookingsCount;
  final int completedBookingsCount;
  final double totalEarnings;
  final String? errorMessage;

  const HomeState({
    this.status = HomeStatus.initial,
    this.pendingRequests = const [],
    this.isAvailable = true,
    this.totalBookingsCount = 0,
    this.pendingBookingsCount = 0,
    this.completedBookingsCount = 0,
    this.totalEarnings = 0.0,
    this.errorMessage,
  });

  HomeState copyWith({
    HomeStatus? status,
    List<BookingModel>? pendingRequests,
    bool? isAvailable,
    int? totalBookingsCount,
    int? pendingBookingsCount,
    int? completedBookingsCount,
    double? totalEarnings,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      pendingRequests: pendingRequests ?? this.pendingRequests,
      isAvailable: isAvailable ?? this.isAvailable,
      totalBookingsCount: totalBookingsCount ?? this.totalBookingsCount,
      pendingBookingsCount: pendingBookingsCount ?? this.pendingBookingsCount,
      completedBookingsCount: completedBookingsCount ?? this.completedBookingsCount,
      totalEarnings: totalEarnings ?? this.totalEarnings,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        pendingRequests,
        isAvailable,
        totalBookingsCount,
        pendingBookingsCount,
        completedBookingsCount,
        totalEarnings,
        errorMessage,
      ];
}
