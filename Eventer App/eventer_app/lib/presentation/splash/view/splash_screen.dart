import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/presentation/splash/cubit/splash_cubit.dart';
import 'package:eventer_app/presentation/splash/view/views/event_hub_logo.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SplashCubit(),
      child: BlocListener<SplashCubit, SplashState>(
        listener: (context, state) {
          if (state is SplashNavigate) {
            final route = switch (state.destination) {
              SplashDestination.onboarding => AppRoutes.onboarding,
              SplashDestination.signIn => AppRoutes.signIn,
              SplashDestination.main => AppRoutes.main,
            };
            Navigator.pushReplacementNamed(context, route);
          }
        },
        child: Scaffold(
          backgroundColor: const Color(0xFFF5F5FF),
          body: Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(-0.4, -0.5),
                radius: 0.7,
                colors: [Color(0xFFDDDDFF), Color(0xFFF5F5FF)],
              ),
            ),
            child: const Center(child: EventHubLogo()),
          ),
        ),
      ),
    );
  }
}
