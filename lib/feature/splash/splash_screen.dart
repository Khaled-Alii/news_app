import 'package:flutter/material.dart';
import 'package:news_app/core/datasource/local_data/storage_key.dart';
import 'package:news_app/core/datasource/local_data/storage_manager.dart';
import 'package:news_app/feature/auth/login_screen.dart';
import 'package:news_app/feature/main/main_screen.dart';
import 'package:news_app/feature/onboarding/onboarding_screen.dart';
import 'package:dartx/dartx.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future<void> transition() async {
    final bool onboardingComplete =
        StorageManager().read(StorageKey.onboardingComplete) ?? false;
    final bool isLogin = StorageManager().read(StorageKey.isLogin) ?? false;
    await Future.delayed(2.seconds);
    if (!mounted) return;
    if (!onboardingComplete) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(
          builder: (BuildContext context) => OnboardingScreen(),
        ),
      );
    } else if (!isLogin) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(
          builder: (BuildContext context) => LoginScreen(),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(
          builder: (BuildContext context) => MainScreen(),
        ),
      );
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    transition();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Image.asset(
        'assets/images/splash.png',
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }
}
