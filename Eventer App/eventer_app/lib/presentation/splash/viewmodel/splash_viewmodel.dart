import 'package:flutter/material.dart';
import 'package:eventer_app/core/utils/storage_service.dart';

enum SplashDestination { onboarding, signIn, main }

class SplashViewModel extends ChangeNotifier {
  SplashViewModel() {
    _start();
  }

  SplashDestination? _destination;
  SplashDestination? get destination => _destination;

  Future<void> _start() async {
    await Future.delayed(const Duration(seconds: 2));
    final storage = StorageService.instance;

    if (!await storage.isOnboardingDone()) {
      _destination = SplashDestination.onboarding;
    } else if (await storage.isLoggedIn()) {
      _destination = SplashDestination.main;
    } else if (await storage.hasRememberedCredentials()) {
      final creds = await storage.getRememberedCredentials();
      final user = await storage.getSignedUpUser();
      if (creds != null && user != null &&
          creds['email'] == user['email'] &&
          creds['password'] == user['password']) {
        await storage.setLoggedIn(true);
        _destination = SplashDestination.main;
      } else {
        _destination = SplashDestination.signIn;
      }
    } else {
      _destination = SplashDestination.signIn;
    }
    notifyListeners();
  }
}
