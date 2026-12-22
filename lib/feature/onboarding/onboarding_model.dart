final class OnboardingModel {
  final String path, title, subtitle, buttonText;

  const OnboardingModel({
    required this.path,
    required this.title,
    required this.subtitle,
    required this.buttonText,
  });

  static const List<OnboardingModel> onboardingData = [
    OnboardingModel(
      path: 'assets/images/onboarding1.png',
      title: 'Trending News ',
      subtitle: 'Stay in the loop with the biggest breaking stories in a stunning visual slider. Just swipe to explore what’s trending right now!',
      buttonText: 'Next',
    ),
    OnboardingModel(
      path: 'assets/images/onboarding2.png',
      title: 'Pick What You Love',
      subtitle: 'No more endless scrolling! Tap into your favorite topics like Tech, Politics, or Sports and get personalized news in seconds',
      buttonText: 'Next',
    ),
    OnboardingModel(
      path: 'assets/images/onboarding3.png',
      title: 'Save It. Read It Later. Stay Smart.',
      subtitle: 'Found something interesting? Tap the bookmark and come back to it anytime. Never lose a great read again!',
      buttonText: 'Get Started',
    ),
  ];
}
