import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';

import 'package:eventer_app/presentation/onboarding/viewmodel/onboarding_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

/// Bottom purple panel of the onboarding screen showing the current page's
/// title + subtitle, the dot indicator, and the Skip / Next controls.
class OnboardingBottomPanel extends StatelessWidget {
  const OnboardingBottomPanel({
    super.key,
    required this.pageController,
    required this.currentPage,
    required this.isLastPage,
    required this.onSkip,
    required this.onNext,
  });

  final PageController pageController;
  final int currentPage;
  final bool isLastPage;
  final VoidCallback onSkip;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    String getTitle(int index) {
      switch (index) {
        case 0: return context.l10n.onboardingTitle1;
        case 1: return context.l10n.onboardingTitle2;
        case 2: return context.l10n.onboardingTitle3;
        default: return '';
      }
    }

    String getSubtitle(int index) {
      switch (index) {
        case 0: return context.l10n.onboardingSubtitle1;
        case 1: return context.l10n.onboardingSubtitle2;
        case 2: return context.l10n.onboardingSubtitle3;
        default: return '';
      }
    }

    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        height: 300,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(32),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              getTitle(currentPage),
              style: AppTextStyles.h1.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.w700,
                fontSize: 22,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              getSubtitle(currentPage),
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.white.withValues(alpha: 0.75),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            // Skip + Dots + Next
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Skip
                GestureDetector(
                  onTap: onSkip,
                  child: Text(
                    context.l10n.skip,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.white.withValues(alpha: 0.6),
                    ),
                  ),
                ),
                // Dots Indicator
                SmoothPageIndicator(
                  controller: pageController,
                  count: OnboardingViewModel.totalPages,
                  effect: const ExpandingDotsEffect(
                    dotColor: Color(0x80FFFFFF),
                    activeDotColor: AppColors.white,
                    dotHeight: 8,
                    dotWidth: 8,
                    expansionFactor: 3,
                  ),
                ),
                // Next / Start
                GestureDetector(
                  onTap: onNext,
                  child: Text(
                    isLastPage ? context.l10n.getStarted : context.l10n.next,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
