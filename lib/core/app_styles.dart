import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AppStyles {
  static String fontFamily = 'OpenSansCondensed';

  static TextStyle screenTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.black,
  );

  static TextStyle blueHeader = TextStyle(
    fontFamily: fontFamily,
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: AppColors.r0B8FAC,
  );

  static TextStyle subtitleStyle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    color: AppColors.grey,
  );

  static TextStyle fieldLabelStyle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.black,
  );

  static TextStyle buttonTextStyle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  static TextStyle linkTextStyle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.r0B8FAC,
  );
}