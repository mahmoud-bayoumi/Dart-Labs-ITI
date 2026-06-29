import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/locale/app_locale_notifier.dart';
import 'package:eventer_app/core/theme/app_theme.dart';
import 'package:eventer_app/data/repositories/favorites_service.dart';
import 'package:eventer_app/l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FavoritesService.instance.init();
  runApp(const EventHubApp());
}

class EventHubApp extends StatelessWidget {
  const EventHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppLocaleNotifier.instance,
      builder: (_, __) {
        return MaterialApp(
          title: 'EventHub',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          locale: AppLocaleNotifier.instance.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          initialRoute: AppRoutes.splash,
          onGenerateRoute: generateRoute,
        );
      },
    );
  }
}
