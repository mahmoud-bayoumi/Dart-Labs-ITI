import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/utils/storage_service.dart';
import 'package:eventer_app/presentation/onboarding/view/views/onboarding_bottom_panel.dart';
import 'package:eventer_app/presentation/onboarding/view/views/onboarding_image_section.dart';
import 'package:eventer_app/presentation/onboarding/viewmodel/onboarding_viewmodel.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  late final OnboardingViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = OnboardingViewModel();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _vm.dispose();
    super.dispose();
  }

  Future<void> _goToSignIn() async {
    await StorageService.instance.setOnboardingDone();
    if (mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.signIn);
    }
  }

  Future<void> _next() async {
    if (_vm.isLastPage) {
      await _goToSignIn();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: ListenableBuilder(
        listenable: _vm,
        builder: (context, _) {
          return Stack(
            children: [
              OnboardingImageSection(
                pageController: _pageController,
                onPageChanged: _vm.onPageChanged,
              ),
              OnboardingBottomPanel(
                pageController: _pageController,
                currentPage: _vm.currentPage,
                isLastPage: _vm.isLastPage,
                onSkip: _goToSignIn,
                onNext: _next,
              ),
            ],
          );
        },
      ),
    );
  }
}
