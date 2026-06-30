import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eventer_app/core/utils/storage_service.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthState());

  // ── UI toggles ────────────────────────────────────────────────────
  void togglePasswordVisibility() =>
      emit(state.copyWith(obscurePassword: !state.obscurePassword));

  void toggleConfirmPasswordVisibility() => emit(
      state.copyWith(obscureConfirmPassword: !state.obscureConfirmPassword));

  void toggleRememberMe() =>
      emit(state.copyWith(rememberMe: !state.rememberMe));

  /// Load saved credentials into state so the form can pre-fill.
  Future<void> loadRememberedCredentials() async {
    final creds = await StorageService.instance.getRememberedCredentials();
    if (creds != null && (creds['email']?.isNotEmpty ?? false)) {
      emit(state.copyWith(
        prefillEmail: creds['email'],
        prefillPassword: creds['password'],
        rememberMe: true,
      ));
    }
  }

  // ── Sign-in ───────────────────────────────────────────────────────
  Future<void> signIn(String email, String password) async {
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    await Future.delayed(const Duration(milliseconds: 700));

    final storage = StorageService.instance;
    final user = await storage.getSignedUpUser();

    if (user == null) {
      emit(state.copyWith(
          status: AuthStatus.failure,
          errorMessage: 'No account found. Please sign up first.'));
      return;
    }

    if (user['email'] != email || user['password'] != password) {
      emit(state.copyWith(
          status: AuthStatus.failure,
          errorMessage: 'Invalid email or password.'));
      return;
    }

    await storage.setLoggedIn(true);

    if (state.rememberMe) {
      await storage.saveRememberedCredentials(email, password);
    } else {
      await storage.clearRememberedCredentials();
    }

    emit(state.copyWith(status: AuthStatus.success));
  }

  // ── Sign-up ───────────────────────────────────────────────────────
  Future<void> signUp(String name, String email, String password) async {
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    await Future.delayed(const Duration(milliseconds: 700));
    await StorageService.instance.saveSignedUpUser(name, email, password);
    emit(state.copyWith(status: AuthStatus.success));
  }

  /// Reset to initial so the screen can be reused (e.g. on pop).
  void reset() => emit(const AuthState());
}