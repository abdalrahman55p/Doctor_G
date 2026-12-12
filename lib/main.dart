import 'package:doctor_g/screens/onboarding_screen.dart';
import 'package:doctor_g/screens/payment_screen.dart';
import 'package:doctor_g/screens/payment_success_screen.dart';
import 'package:flutter/material.dart';
import 'core/app_colors.dart';
import 'core/app_styles.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: AppStyles.fontFamily,
        scaffoldBackgroundColor: AppColors.white,
      ),
      home: OnboardingScreen(),
    );
  }
}