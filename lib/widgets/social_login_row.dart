import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../core/app_styles.dart';

class SocialLoginRow extends StatelessWidget {
  final VoidCallback onFacebookTap;
  final VoidCallback onGoogleTap;
  final String facebookAsset;
  final String googleAsset;

  const SocialLoginRow(
    { super.key, 
    required this.onFacebookTap,
    required this.onGoogleTap,
    this.facebookAsset = 'assets/icons/facbok.png',
    this.googleAsset = 'assets/icons/gogle.png',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('OR', style: AppStyles.subtitleStyle),
        SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: onFacebookTap,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.white,
                  border: Border.all(color: AppColors.grey),
                ),
                padding: EdgeInsets.all(10),
                child: Image.asset(
                  facebookAsset,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            SizedBox(width: 24),
            GestureDetector(
              onTap: onGoogleTap,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.white,
                  border: Border.all(color: AppColors.grey),
                ),
                padding: EdgeInsets.all(10),
                child: Image.asset(
                  googleAsset,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}