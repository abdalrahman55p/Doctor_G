import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../core/app_styles.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/social_login_row.dart';
import 'home_screen.dart';

class CreateAccountScreen extends StatelessWidget {
  final Color? primaryColor;
  final Color? backgroundColor;
  const CreateAccountScreen(
    { super.key,
       this.primaryColor, 
       this.backgroundColor
       });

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
              SizedBox(height: 10),
              Center(
                child: Text(
                  'Create New Account', 
                style: AppStyles.blueHeader.copyWith(color: mainColor),
                ),
              ),
              SizedBox(height: 24),
              CustomTextField(
                label: 'Full Name',
                hint: 'Enter Your Full Name',
                 accentColor: mainColor,
              ),
              SizedBox(height: 16),
              CustomTextField(
                label: 'Password',
                hint: 'Enter Your Password',
                 accentColor: mainColor,
                isPassword: true,
              ),
              SizedBox(height: 16),
              CustomTextField(
                label: 'Email',
                hint: 'Enter Your Email',
                 accentColor: mainColor,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 16),
              CustomTextField(
                label: 'Mobile Number',
                hint: 'Enter Your Phone Number',
                 accentColor: mainColor,
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 24),
              PrimaryButton(
                title: 'Sign Up', 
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
                buttonColor:  AppColors.e5A88C6, color: bgColor,
              ),
              SizedBox(height: 20),
              SocialLoginRow(
                onFacebookTap: () {},
                onGoogleTap: () {},
              ),
              SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account? ", style: AppStyles.subtitleStyle),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text('Sign In', style: AppStyles.linkTextStyle),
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