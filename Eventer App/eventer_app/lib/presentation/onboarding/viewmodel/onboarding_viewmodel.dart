import 'package:flutter/material.dart';

/// ViewModel for the Onboarding screen. Tracks the current page index.
class OnboardingViewModel extends ChangeNotifier {
  int _currentPage = 0;
  int get currentPage => _currentPage;

  static const int totalPages = 3;

  void onPageChanged(int index) {
    _currentPage = index;
    notifyListeners();
  }

  bool get isLastPage => _currentPage == totalPages - 1;
}