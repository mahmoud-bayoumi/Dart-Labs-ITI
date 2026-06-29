import 'package:flutter/material.dart';

/// Manages the active [Locale] for the EventHub app.
///
/// Supported locales: English (`en`) and Arabic (`ar`).
/// The chosen locale is held in memory; extend with
/// `shared_preferences` to persist across restarts if needed.
///
/// Usage:
/// ```dart
/// // Listen to locale changes
/// ListenableBuilder(
///   listenable: AppLocaleNotifier.instance,
///   builder: (_, __) => MaterialApp(locale: AppLocaleNotifier.instance.locale),
/// );
///
/// // Toggle from anywhere
/// AppLocaleNotifier.instance.toggle();
/// ```
class AppLocaleNotifier extends ChangeNotifier {
  AppLocaleNotifier._();

  /// Singleton instance.
  static final AppLocaleNotifier instance = AppLocaleNotifier._();

  /// Currently active locale.
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  bool get isArabic => _locale.languageCode == 'ar';
  bool get isEnglish => _locale.languageCode == 'en';

  /// Switch between English and Arabic.
  void toggle() {
    _locale = isArabic ? const Locale('en') : const Locale('ar');
    notifyListeners();
  }

  /// Set an explicit locale.
  void setLocale(Locale locale) {
    if (_locale == locale) return;
    _locale = locale;
    notifyListeners();
  }
}
