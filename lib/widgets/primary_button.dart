import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../core/app_styles.dart';

class PrimaryButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  final Color? color;
  final Color? buttonColor;
  final Color? textColor;

  PrimaryButton({
    required this.title,
    required this.onPressed,
    this.color,
    this.buttonColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    Color activeColor = buttonColor ?? color ?? AppColors.e5A88C6;
    Color activeTextColor = textColor ?? AppColors.white;

    return SizedBox(
      width: double.infinity,
      height: 52.0,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: activeColor,
          foregroundColor: activeTextColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          elevation: 0.0,
        ),
        child: Text(
          title,
          style: TextStyle(
            fontFamily: AppStyles.fontFamily,
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
            color: activeTextColor,
          ),
        ),
      ),
    );
  }
}