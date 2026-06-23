import 'package:flutter/material.dart';

/// ViewModel for the Splash screen.
/// Handles the timed auto-navigation to onboarding.
class SplashViewModel extends ChangeNotifier {
  SplashViewModel() {
    _startTimer();
  }

  bool _navigateToOnboarding = false;
  bool get navigateToOnboarding => _navigateToOnboarding;

  Future<void> _startTimer() async {
    await Future.delayed(const Duration(seconds: 2));
    _navigateToOnboarding = true;
    notifyListeners();
  }
}