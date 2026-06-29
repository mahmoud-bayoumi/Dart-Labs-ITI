import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/presentation/splash/view/views/event_hub_logo.dart';
import 'package:eventer_app/presentation/splash/viewmodel/splash_viewmodel.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final SplashViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = SplashViewModel();
    _vm.addListener(_onVmChanged);
  }

  void _onVmChanged() {
    if (_vm.destination == null || !mounted) return;
    final route = switch (_vm.destination!) {
      SplashDestination.onboarding => AppRoutes.onboarding,
      SplashDestination.signIn => AppRoutes.signIn,
      SplashDestination.main => AppRoutes.main,
    };
    Navigator.pushReplacementNamed(context, route);
  }

  @override
  void dispose() {
    _vm.removeListener(_onVmChanged);
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
    );
  }
}
