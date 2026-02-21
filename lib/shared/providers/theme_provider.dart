import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../services/storage/shared_preferences_service.dart';

part 'theme_provider.g.dart';

/// Available theme modes
enum AppThemeMode {
  light,
  dark,
  system;

  ThemeMode toThemeMode() {
    switch (this) {
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
      case AppThemeMode.system:
        return ThemeMode.system;
    }
  }

  static AppThemeMode fromString(String value) {
    return AppThemeMode.values.firstWhere(
      (mode) => mode.name == value,
      orElse: () => AppThemeMode.system,
    );
  }
}

/// Provider for theme mode state
@riverpod
class ThemeModeNotifier extends _$ThemeModeNotifier {
  static const String _storageKey = 'theme_mode';

  @override
  ThemeMode build() {
    _loadThemeMode();
    return ThemeMode.system;
  }

  Future<void> _loadThemeMode() async {
    final prefsService = SharedPreferencesService.instance;
    await prefsService.initialize();

    final savedTheme = prefsService.getString(_storageKey);
    if (savedTheme != null) {
      final themeMode = AppThemeMode.fromString(savedTheme);
      state = themeMode.toThemeMode();
    }
  }

  Future<void> setThemeMode(AppThemeMode mode) async {
    state = mode.toThemeMode();
    final prefsService = SharedPreferencesService.instance;
    await prefsService.setString(_storageKey, mode.name);
  }

  Future<void> toggleTheme() async {
    final currentMode = AppThemeMode.values.firstWhere(
      (mode) => mode.toThemeMode() == state,
      orElse: () => AppThemeMode.system,
    );

    AppThemeMode newMode;
    switch (currentMode) {
      case AppThemeMode.light:
        newMode = AppThemeMode.dark;
        break;
      case AppThemeMode.dark:
        newMode = AppThemeMode.light;
        break;
      case AppThemeMode.system:
        newMode = AppThemeMode.light;
        break;
    }

    await setThemeMode(newMode);
  }
}

/// Convenience provider for watching theme mode
final themeModeProvider = themeModeNotifierProvider;
