/// Static content shown on each onboarding page.
class OnboardingPage {
  const OnboardingPage({
    required this.imageUrl,
    required this.title,
    required this.subtitle,
  });

  final String imageUrl;
  final String title;
  final String subtitle;
}

/// The three onboarding pages (image + title + subtitle).
const onboardingPages = <OnboardingPage>[
  OnboardingPage(
    imageUrl: 'assets/images/onboarding_page1.png',
    title: 'Explore Upcoming and\nNearby Events',
    subtitle:
        'In publishing and graphic design, Lorem is\na placeholder text commonly',
  ),
  OnboardingPage(
    imageUrl: 'assets/images/onboarding_page2.png',
    title: 'Web Have Modern\nEvents Calendar',
    subtitle:
        'In publishing and graphic design, Lorem is\na placeholder text commonly',
  ),
  OnboardingPage(
    imageUrl: 'assets/images/onboarding_page3.png',
    title: 'To Look Up More Events or\nActivities Nearby By Map',
    subtitle:
        'In publishing and graphic design, Lorem is\na placeholder text commonly',
  ),
];
