import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_styles.dart';
import 'primary_button.dart';

class ForgotPasswordSheet extends StatefulWidget {
  final Color? buttonColor;
  final Function(String) onContinue;

  const ForgotPasswordSheet({super.key, 
    required this.onContinue,
    this.buttonColor,
  });

  @override
  _ForgotPasswordSheetState createState() => _ForgotPasswordSheetState();
}

class _ForgotPasswordSheetState extends State<ForgotPasswordSheet> {
  TextEditingController emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color btnColor = widget.buttonColor ?? AppColors.r0B8FAC;

    return Container(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 12,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.grey,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          SizedBox(height: 20),
          Text('Forgot password', style: AppStyles.screenTitle),
          SizedBox(height: 8),
          Text(
            'Enter your email for the verification proccesss,\n we will send 4 digits code to your email.',
            style: AppStyles.linkTextStyle,
          ),
          SizedBox(height: 20),
          TextField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            style: TextStyle(
              fontFamily: AppStyles.fontFamily,
              fontSize: 16,
              color: AppColors.black,
            ),
            decoration: InputDecoration(
              hintText: 'Email',
              hintStyle: TextStyle(
                fontFamily: AppStyles.fontFamily,
                color: AppColors.grey,
              ),
              filled: true,
              fillColor: AppColors.white,
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.grey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.r0B8FAC, width: 1.5),
              ),
            ),
          ),
          SizedBox(height: 22),
          PrimaryButton(
            title: 'Continue',
            color: AppColors.e5A88C6,
            onPressed: () {
              widget.onContinue(emailController.text.trim());
            },
          ),
        ],
      ),
    );
  }
}