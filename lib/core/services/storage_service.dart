import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

/// StorageService provides standard Hive operations to persist configurations (like theme).
class StorageService {
  late Box _settingsBox;

  /// Initializes the Hive database and opens the settings box.
  Future<void> init([String? path]) async {
    if (path != null) {
      Hive.init(path);
    } else {
      await Hive.initFlutter();
    }
    _settingsBox = await Hive.openBox('settings_box');
  }

  /// Retrieves the persisted theme selection, defaulting to system theme.
  ThemeMode getThemeMode() {
    final mode = _settingsBox.get('theme_mode', defaultValue: 'system');
    switch (mode) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }

  /// Persists the theme selection.
  Future<void> saveThemeMode(ThemeMode mode) async {
    String modeStr = 'system';
    if (mode == ThemeMode.light) {
      modeStr = 'light';
    } else if (mode == ThemeMode.dark) {
      modeStr = 'dark';
    }
    await _settingsBox.put('theme_mode', modeStr);
  }

  /// Retrieves availability status.
  bool getAvailability() {
    return _settingsBox.get('is_available', defaultValue: true);
  }

  /// Persists availability status.
  Future<void> saveAvailability(bool isAvailable) async {
    await _settingsBox.put('is_available', isAvailable);
  }
}
