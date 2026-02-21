import 'dart:ui';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../services/storage/shared_preferences_service.dart';

part 'locale_provider.g.dart';

/// Supported locales in the app
const supportedLocales = [
  Locale('en'), // English
  Locale('es'), // Spanish
  Locale('fr'), // French
];

/// Provider for locale state
@riverpod
class LocaleNotifier extends _$LocaleNotifier {
  static const String _storageKey = 'locale';

  @override
  Locale build() {
    _loadLocale();
    return const Locale('en');
  }

  Future<void> _loadLocale() async {
    final prefsService = SharedPreferencesService.instance;
    await prefsService.initialize();

    final savedLocale = prefsService.getString(_storageKey);
    if (savedLocale != null) {
      state = Locale(savedLocale);
    }
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;
    final prefsService = SharedPreferencesService.instance;
    await prefsService.setString(_storageKey, locale.languageCode);
  }

  Future<void> setLocaleFromLanguageCode(String languageCode) async {
    await setLocale(Locale(languageCode));
  }
}

/// Convenience provider for watching locale
final localeProvider = localeNotifierProvider;
