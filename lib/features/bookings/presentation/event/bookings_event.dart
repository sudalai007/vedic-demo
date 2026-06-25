import 'package:equatable/equatable.dart';

abstract class BookingsEvent extends Equatable {
  const BookingsEvent();

  @override
  List<Object?> get props => [];
}

class LoadBookingsEvent extends BookingsEvent {}

class SearchQueryChangedEvent extends BookingsEvent {
  final String query;

  const SearchQueryChangedEvent(this.query);

  @override
  List<Object?> get props => [query];
}

class FilterStatusChangedEvent extends BookingsEvent {
  final String statusFilter; // 'all', 'pending', 'confirmed', 'completed'

  const FilterStatusChangedEvent(this.statusFilter);

  @override
  List<Object?> get props => [statusFilter];
}
