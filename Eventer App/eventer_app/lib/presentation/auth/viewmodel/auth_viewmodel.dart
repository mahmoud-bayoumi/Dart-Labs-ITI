import 'package:flutter/material.dart';
import 'package:eventer_app/core/utils/storage_service.dart';

class AuthViewModel extends ChangeNotifier {
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _rememberMe = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  bool get obscurePassword => _obscurePassword;
  bool get obscureConfirmPassword => _obscureConfirmPassword;
  bool get rememberMe => _rememberMe;
  String? get errorMessage => _errorMessage;

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    _obscureConfirmPassword = !_obscureConfirmPassword;
    notifyListeners();
  }

  void toggleRememberMe() {
    _rememberMe = !_rememberMe;
    notifyListeners();
  }

  Future<bool> signIn(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 800));

    final storage = StorageService.instance;
    final user = await storage.getSignedUpUser();

    if (user == null) {
      _errorMessage = 'No account found. Please sign up first.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    if (user['email'] != email || user['password'] != password) {
      _errorMessage = 'Invalid email or password.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    await storage.setLoggedIn(true);

    if (_rememberMe) {
      await storage.saveRememberedCredentials(email, password);
    } else {
      await storage.clearRememberedCredentials();
    }

    _isLoading = false;
    notifyListeners();
    return true;
  }

  Future<bool> signUp(String name, String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 800));

    await StorageService.instance.saveSignedUpUser(name, email, password);

    _isLoading = false;
    notifyListeners();
    return true;
  }
}
