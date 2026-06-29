import 'package:flutter/material.dart';
import 'package:eventer_app/presentation/auth/view/reset_password_screen.dart';
import 'package:eventer_app/presentation/auth/view/sign_in_screen.dart';
import 'package:eventer_app/presentation/auth/view/sign_up_screen.dart';
import 'package:eventer_app/presentation/auth/view/verification_screen.dart';
import 'package:eventer_app/presentation/event_details/view/event_details_screen.dart';
import 'package:eventer_app/presentation/notifications/view/notifications_screen.dart';
import 'package:eventer_app/presentation/onboarding/view/onboarding_screen.dart';
import 'package:eventer_app/presentation/profile/view/profile_screen.dart';
import 'package:eventer_app/presentation/search/view/search_screen.dart';
import 'package:eventer_app/presentation/search/view/see_all_screen.dart';
import 'package:eventer_app/presentation/splash/view/splash_screen.dart';
import 'package:eventer_app/app/main_shell.dart';

/// Named route constants for the EventHub app.
abstract final class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const verification = '/verification';
  static const resetPassword = '/reset-password';
  static const main = '/main';
  static const eventDetails = '/event-details';
  static const seeAll = '/see-all';
  static const notifications = '/notifications';
  static const profile = '/profile';
  static const search = '/search';
}

/// Route generator used by [MaterialApp.onGenerateRoute].
Route<dynamic> generateRoute(RouteSettings settings) {
  final args = settings.arguments;

  switch (settings.name) {
    case AppRoutes.splash:
      return _fade(const SplashScreen());
    case AppRoutes.onboarding:
      return _fade(const OnboardingScreen());
    case AppRoutes.signIn:
      return _slide(const SignInScreen());
    case AppRoutes.signUp:
      return _slide(const SignUpScreen());
    case AppRoutes.verification:
      return _slide(const VerificationScreen());
    case AppRoutes.resetPassword:
      return _slide(const ResetPasswordScreen());
    case AppRoutes.main:
      return _fade(const MainShell());
    case AppRoutes.eventDetails:
      final eventId = args is String ? args : '';
      return _slide(EventDetailsScreen(eventId: eventId));
    case AppRoutes.seeAll:
      final type = args is String ? args : 'all';
      return _slide(SeeAllScreen(type: type));
    case AppRoutes.notifications:
      return _slide(const NotificationsScreen());
    case AppRoutes.profile:
      return _slide(const ProfileScreen());
    case AppRoutes.search:
      return _fade(const SearchScreen());
    default:
      return _fade(const SplashScreen());
  }
}

PageRouteBuilder<T> _fade<T>(Widget page) => PageRouteBuilder(
      settings: RouteSettings(name: page.runtimeType.toString()),
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, anim, __, child) =>
          FadeTransition(opacity: anim, child: child),
      transitionDuration: const Duration(milliseconds: 300),
    );

PageRouteBuilder<T> _slide<T>(Widget page) => PageRouteBuilder(
      settings: RouteSettings(name: page.runtimeType.toString()),
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, anim, __, child) => SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: anim, curve: Curves.easeInOut)),
        child: child,
      ),
      transitionDuration: const Duration(milliseconds: 350),
    );