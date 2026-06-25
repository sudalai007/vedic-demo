import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Base event for Theme operations.
abstract class ThemeEvent extends Equatable {
  const ThemeEvent();

  @override
  List<Object?> get props => [];
}

/// Dispatched to load the persisted theme state.
class ThemeInitEvent extends ThemeEvent {}

/// Dispatched to update the theme state and persist it.
class ThemeChangedEvent extends ThemeEvent {
  final ThemeMode themeMode;

  const ThemeChangedEvent(this.themeMode);

  @override
  List<Object?> get props => [themeMode];
}
