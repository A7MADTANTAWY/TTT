import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

class AppTheme {
  static ThemeData light = ThemeData(
    scaffoldBackgroundColor: AppColors.gray9,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.softPrimary,
      error: AppColors.danger,
      background: AppColors.gray9,
    ),
    textTheme: const TextTheme(
      bodyLarge: AppTextStyles.bodyL500,
      bodyMedium: AppTextStyles.bodyM500,
      bodySmall: AppTextStyles.bodyS400,
    ),
    useMaterial3: true,
  );
}
