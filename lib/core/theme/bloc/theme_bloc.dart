import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '../../services/storage_service.dart';
import 'theme_event.dart';
import 'theme_state.dart';

/// ThemeBloc coordinates the application theme settings state transitions.
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final StorageService _storageService;

  ThemeBloc(this._storageService) : super(const ThemeState(ThemeMode.system)) {
    on<ThemeInitEvent>(_onInit);
    on<ThemeChangedEvent>(_onChanged);
  }

  void _onInit(ThemeInitEvent event, Emitter<ThemeState> emit) {
    final mode = _storageService.getThemeMode();
    emit(ThemeState(mode));
  }

  Future<void> _onChanged(ThemeChangedEvent event, Emitter<ThemeState> emit) async {
    await _storageService.saveThemeMode(event.themeMode);
    emit(ThemeState(event.themeMode));
  }
}
