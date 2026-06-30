import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/utils/storage_service.dart';
import 'package:eventer_app/presentation/onboarding/cubit/onboarding_cubit.dart';
import 'package:eventer_app/presentation/onboarding/view/views/onboarding_bottom_panel.dart';
import 'package:eventer_app/presentation/onboarding/view/views/onboarding_image_section.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _goToSignIn() async {
    await StorageService.instance.setOnboardingDone();
    if (mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.signIn);
    }
  }

  Future<void> _next(OnboardingCubit cubit) async {
    if (cubit.isLastPage) {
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
    return BlocProvider(
      create: (_) => OnboardingCubit(),
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: BlocBuilder<OnboardingCubit, OnboardingState>(
          builder: (context, state) {
            final cubit = context.read<OnboardingCubit>();
            return Stack(
              children: [
                OnboardingImageSection(
                  pageController: _pageController,
                  onPageChanged: cubit.onPageChanged,
                ),
                OnboardingBottomPanel(
                  pageController: _pageController,
                  currentPage: cubit.currentPage,
                  isLastPage: cubit.isLastPage,
                  onSkip: _goToSignIn,
                  onNext: () => _next(cubit),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
