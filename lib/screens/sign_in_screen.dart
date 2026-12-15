import 'package:doctor_g/widgets/forgot_password_sheet.dart';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../core/app_styles.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/social_login_row.dart';
import '../widgets/enter_code_sheet.dart';
import '../widgets/reset_password_sheet.dart';
import 'create_account_screen.dart';
import 'home_screen.dart';

class SignInScreen extends StatelessWidget {
  final Color? primaryColor;
  final Color? backgroundColor;

  const SignInScreen({super.key, this.primaryColor, this.backgroundColor});

  void _openForgotPasswordFlow(BuildContext context) {
    Color mainColor = primaryColor ?? AppColors.e5A88C6;
    Color bgColor = backgroundColor ?? AppColors.signInBg;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return ForgotPasswordSheet(
          buttonColor: AppColors.signInBg,
          onContinue: (email) {
            Navigator.pop(sheetContext);
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (codeSheetContext) {
                return EnterCodeSheet(
                  onContinue: (code) {
                    Navigator.pop(codeSheetContext);
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (resetSheetContext) {
                        return ResetPasswordSheet(
                          onUpdatePassword: (newPass, confirmPass) {
                            Navigator.pop(resetSheetContext);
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
                        );
                      },
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Color mainColor = primaryColor ?? AppColors.e5A88C6;
    Color bgColor = backgroundColor ?? AppColors.signInBg;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16),
              Center(
                child: Text(
                  'Welcome',
                  style: AppStyles.blueHeader.copyWith(color: mainColor),
                ),
              ),
              SizedBox(height: 28),
              Text('Sign In', style: AppStyles.screenTitle),
              SizedBox(height: 8),
              Text(
                'Korem ipsum dolor sit amet,consectetur \nadipiscing elit.',
                style: AppStyles.subtitleStyle,
              ),
              SizedBox(height: 24),
              CustomTextField(
                label: 'Email',
                hint: 'Enter Your Email',
                keyboardType: TextInputType.emailAddress,
                accentColor: mainColor,
              ),
              SizedBox(height: 18),
              CustomTextField(
                label: 'Password',
                hint: 'Enter Your Password',
                isPassword: true,
                accentColor: mainColor,
              ),
              SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    _openForgotPasswordFlow(context);
                  },
                  child: Text(
                    'Forgot Password',
                    style: AppStyles.linkTextStyle.copyWith(color: mainColor),
                  ),
                ),
              ),
              SizedBox(height: 12),
              PrimaryButton(
                title: 'Sign In',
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
                buttonColor: AppColors.e5A88C6,
                color: bgColor,
              ),
              SizedBox(height: 24),
              SocialLoginRow(onFacebookTap: () {}, onGoogleTap: () {}),
              SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: AppStyles.subtitleStyle,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CreateAccountScreen(),
                        ),
                      );
                    },
                    child: Text(
                      'Sign Up',
                      style: AppStyles.linkTextStyle.copyWith(color: mainColor),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}