import 'package:flutter/material.dart';
import 'package:news_app/core/datasource/local_data/storage_key.dart';
import 'package:news_app/core/datasource/local_data/storage_manager.dart';
import 'package:news_app/core/widgets/custom_elevated_button_widget.dart';
import 'package:news_app/feature/auth/login_screen.dart';
import 'package:news_app/feature/onboarding/onboarding_controller.dart';
import 'package:news_app/feature/onboarding/onboarding_model.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    print('rebuilt');
    return ChangeNotifierProvider(
      create: (BuildContext context) => OnboardingController(),
      builder: (BuildContext context, child) {
        final controller = context.read<OnboardingController>();
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Color(0xFFF5F5F5),
            actions: [
              Selector<OnboardingController, int>(
                selector: (BuildContext p1, controller) =>
                    controller.currentIndex,
                builder: (BuildContext context, currentIndex, Widget? child) {
                  if (currentIndex != 2) {
                    return TextButton(
                      onPressed: () async {
                        await StorageManager().write(
                          StorageKey.onboardingComplete,
                          true,
                        );
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute<void>(
                            builder: (BuildContext context) => LoginScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Skip',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFFC53030),
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
          body: PageView.builder(
            controller: context.read<OnboardingController>().pageController,
            itemCount: OnboardingModel.onboardingData.length,
            onPageChanged: (int value) {
              controller.onPageChanged(value);
            },
            itemBuilder: (BuildContext context, int index) {
              final onboard = OnboardingModel.onboardingData[index];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 16.0,
                  horizontal: 16,
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Image.asset(
                        onboard.path,
                        height: MediaQuery.of(context).size.height / 2,
                        width: MediaQuery.of(context).size.width,
                      ),
                    ),
                    SizedBox(height: 24),
                    Text(
                      onboard.title,
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    SizedBox(height: 12),
                    Text(
                      onboard.subtitle,
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SmoothPageIndicator(
                        controller: controller.pageController,
                        count: OnboardingModel.onboardingData.length,
                        effect: const JumpingDotEffect(
                          activeDotColor: Color(0xFFC53030),
                          dotColor: Color(0xFFD9D9D9),
                          verticalOffset: 8,
                          dotHeight: 8,
                          dotWidth: 8,
                        ),
                      ),
                    ),
                    Spacer(),
                    CustomElevatedButtonWidget(
                      labelText: onboard.buttonText,
                      onPressed: () {
                        if (!controller.isLastIndex) {
                          controller.pageController.nextPage(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeInOutQuad,
                          );
                        } else {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (BuildContext context) => LoginScreen(),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
