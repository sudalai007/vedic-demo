import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// State encapsulating the current active ThemeMode.
class ThemeState extends Equatable {
  final ThemeMode themeMode;

  const ThemeState(this.themeMode);

  @override
  List<Object?> get props => [themeMode];
}
