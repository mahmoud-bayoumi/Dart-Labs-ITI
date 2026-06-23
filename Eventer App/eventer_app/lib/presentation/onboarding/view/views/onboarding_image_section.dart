import 'package:eventer_app/presentation/onboarding/view/views/onboarding_pages.dart';
import 'package:flutter/material.dart';

/// Upper section of the onboarding screen: a horizontally swipable
/// [PageView] of phone illustration images.
class OnboardingImageSection extends StatelessWidget {
  const OnboardingImageSection({
    super.key,
    required this.pageController,
    required this.onPageChanged,
  });

  final PageController pageController;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      bottom: 120,
      child: Padding(
        padding: const EdgeInsets.only(
          top: 80,
          left: 12,
          right: 12,
          bottom: 20,
        ),
        child: PageView.builder(
          controller: pageController,
          onPageChanged: onPageChanged,
          itemCount: onboardingPages.length,
          itemBuilder: (_, i) {
            return Align(
              alignment: Alignment.topCenter,
              child: Image.asset(
                onboardingPages[i].imageUrl,
                fit: BoxFit.cover,
                width: 350,
              ),
            );
          },
        ),
      ),
    );
  }
}
