import 'package:flutter/material.dart';
import 'package:eventer_app/l10n/app_localizations.dart';

/// Convenience extension so any widget can write:
/// ```dart
/// context.l10n.signIn
/// context.l10n.filterTitle
/// ```
extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
