import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../core/app_styles.dart';
import 'primary_button.dart';

class ResetPasswordSheet extends StatefulWidget {
  final Function(String, String) onUpdatePassword;

  const ResetPasswordSheet(
    {super.key, 
    required this.onUpdatePassword,
  });

  @override
  _ResetPasswordSheetState createState() => _ResetPasswordSheetState();
}

class _ResetPasswordSheetState extends State<ResetPasswordSheet> {
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  bool hideNewPassword = true;
  bool hideConfirmPassword = true;

  @override
  void dispose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
          Text('Reset Password', style: AppStyles.screenTitle),
          SizedBox(height: 8),
          Text(
            'Set the new password for your account so you can login and access all the features.',
            style: AppStyles.linkTextStyle,
          ),
          SizedBox(height: 20),
          TextField(
            controller: newPasswordController,
            obscureText: hideNewPassword,
            style: TextStyle(
              fontFamily: AppStyles.fontFamily,
              fontSize: 16,
              color: AppColors.black,
            ),
            decoration: InputDecoration(
              hintText: 'New Password',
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
              suffixIcon: IconButton(
                icon: Icon(
                  hideNewPassword ? Icons.visibility_off : Icons.visibility,
                  color: AppColors.grey,
                ),
                onPressed: () {
                  setState(() {
                    hideNewPassword = !hideNewPassword;
                  });
                },
              ),
            ),
          ),
          SizedBox(height: 16),
          TextField(
            controller: confirmPasswordController,
            obscureText: hideConfirmPassword,
            style: TextStyle(
              fontFamily: AppStyles.fontFamily,
              fontSize: 16,
              color: AppColors.black,
            ),
            decoration: InputDecoration(
              hintText: 'Re-enter Password',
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
              suffixIcon: IconButton(
                icon: Icon(
                  hideConfirmPassword ? Icons.visibility_off : Icons.visibility,
                  color: AppColors.grey,
                ),
                onPressed: () {
                  setState(() {
                    hideConfirmPassword = !hideConfirmPassword;
                  });
                },
              ),
            ),
          ),
          SizedBox(height: 22),
          PrimaryButton(
            title: 'Update Password',
            color: AppColors.e5A88C6,
            onPressed: () {
              widget.onUpdatePassword(
                newPasswordController.text.trim(),
                confirmPasswordController.text.trim(),
              );
            },
          ),
        ],
      ),
    );
  }
}