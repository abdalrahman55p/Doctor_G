import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../core/app_styles.dart';
import 'home_screen.dart';

class PaymentSuccessScreen extends StatelessWidget {
  final Color? primaryColor;
  final Color? backgroundColor;

  const PaymentSuccessScreen({super.key, 
    this.primaryColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    Color mainColor = primaryColor ?? AppColors.e5A88C6;
    Color bgColor = backgroundColor ?? AppColors.white;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20, 24, 20, 28),
          child: Column(
            children: [
              Spacer(),
              Container(
                width: 148,
                height: 148,
                decoration: BoxDecoration(
                  color: mainColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check,
                  color: AppColors.white,
                  size: 74,
                ),
              ),
              SizedBox(height: 26),
              Text(
                'Congratulations',
                style: TextStyle(
                  fontFamily: AppStyles.fontFamily,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: mainColor,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Your Payment Is Successfully',
                style: TextStyle(
                  fontFamily: AppStyles.fontFamily,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black,
                ),
              ),
              Spacer(),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomeScreen(
                          primaryColor: mainColor,
                          backgroundColor: bgColor,
                        ),
                      ),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainColor,
                    foregroundColor: AppColors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'Back',
                    style: TextStyle(
                      fontFamily: AppStyles.fontFamily,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}