import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const title = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryText,
  );

  static const subtitle = TextStyle(
    fontSize: 14,
    color: AppColors.secondaryText,
  );

  static const body = TextStyle(
    fontSize: 13,
    color: AppColors.primaryText,
  );

  static const hint = TextStyle(
    fontSize: 13,
    color: AppColors.hintText,
  );
}