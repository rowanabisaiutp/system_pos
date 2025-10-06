import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../home/home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  _navigateToHome() async {
    await Future.delayed(const Duration(milliseconds: AppConstants.splashDuration));
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MyHomePage(title: AppConstants.appTitle)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.primaryOrange,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              AppConstants.plantIcon,
              size: AppConstants.splashIconSize,
              color: AppConstants.white,
            ),
            const SizedBox(height: AppConstants.splashIconSpacing),
            const Text(
              AppConstants.appName,
              style: TextStyle(
                fontSize: AppConstants.splashFontSize,
                fontWeight: FontWeight.bold,
                color: AppConstants.white,
                letterSpacing: AppConstants.splashLetterSpacing,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
