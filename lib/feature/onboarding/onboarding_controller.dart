import 'package:flutter/cupertino.dart';
import 'package:news_app/feature/onboarding/onboarding_model.dart';

class OnboardingController extends ChangeNotifier {
  final PageController pageController = PageController();
  int currentIndex = 0;
  bool isLastIndex = false;

  void onPageChanged(int indexPage) {
    currentIndex = indexPage;
    isLastIndex = indexPage == OnboardingModel.onboardingData.length - 1
        ? true
        : false;
    notifyListeners();
  }
}
