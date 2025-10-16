import 'package:flutter/material.dart';
import 'package:front_minya_sqlit/resources/app_colors.dart';
import 'package:front_minya_sqlit/resources/app_text_styles.dart';

class AppButtonStyles {
  AppButtonStyles._();

  static final ButtonStyle primaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: AppColors.purple9CColor,
    foregroundColor: AppColors.whiteColor,
    textStyle: AppTextStyles.white16Color18SemiBold,
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    maximumSize: const Size(double.infinity, 50),
    minimumSize: const Size(double.infinity, 50),
  );
}
