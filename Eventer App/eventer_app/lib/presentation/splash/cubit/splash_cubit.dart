import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eventer_app/core/utils/storage_service.dart';
part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(const SplashInitial()) {
    _start();
  }

  Future<void> _start() async {
    await Future.delayed(const Duration(seconds: 2));
    final storage = StorageService.instance;

    if (!await storage.isOnboardingDone()) {
      emit(const SplashNavigate(SplashDestination.onboarding));
    } else if (await storage.isLoggedIn()) {
      emit(const SplashNavigate(SplashDestination.main));
    } else if (await storage.hasRememberedCredentials()) {
      final creds = await storage.getRememberedCredentials();
      final user = await storage.getSignedUpUser();
      if (creds != null &&
          user != null &&
          creds['email'] == user['email'] &&
          creds['password'] == user['password']) {
        await storage.setLoggedIn(true);
        emit(const SplashNavigate(SplashDestination.main));
      } else {
        emit(const SplashNavigate(SplashDestination.signIn));
      }
    } else {
      emit(const SplashNavigate(SplashDestination.signIn));
    }
  }
}