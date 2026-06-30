part of 'auth_cubit.dart';

enum AuthStatus { initial, loading, success, failure }

final class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.initial,
    this.obscurePassword = true,
    this.obscureConfirmPassword = true,
    this.rememberMe = false,
    this.errorMessage,
    this.prefillEmail,
    this.prefillPassword,
  });

  final AuthStatus status;
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final bool rememberMe;
  final String? errorMessage;
  final String? prefillEmail;
  final String? prefillPassword;

  bool get isLoading => status == AuthStatus.loading;
  bool get isSuccess => status == AuthStatus.success;
  bool get isFailure => status == AuthStatus.failure;

  AuthState copyWith({
    AuthStatus? status,
    bool? obscurePassword,
    bool? obscureConfirmPassword,
    bool? rememberMe,
    String? errorMessage,
    String? prefillEmail,
    String? prefillPassword,
  }) =>
      AuthState(
        status: status ?? this.status,
        obscurePassword: obscurePassword ?? this.obscurePassword,
        obscureConfirmPassword:
            obscureConfirmPassword ?? this.obscureConfirmPassword,
        rememberMe: rememberMe ?? this.rememberMe,
        errorMessage: errorMessage,
        prefillEmail: prefillEmail ?? this.prefillEmail,
        prefillPassword: prefillPassword ?? this.prefillPassword,
      );

  @override
  List<Object?> get props => [
        status,
        obscurePassword,
        obscureConfirmPassword,
        rememberMe,
        errorMessage,
        prefillEmail,
        prefillPassword,
      ];
}