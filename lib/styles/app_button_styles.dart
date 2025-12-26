import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';
import 'app_radii.dart';

enum AppButtonType { fill, border, ghost }

enum AppButtonState { normal, hover, disabled, loading }

enum AppButtonSize { small, medium, large }

class AppButtonStyles {
  static const Map<AppButtonSize, EdgeInsets> padding = {
    AppButtonSize.small: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    AppButtonSize.medium: EdgeInsets.symmetric(horizontal: 28, vertical: 12),
    AppButtonSize.large: EdgeInsets.symmetric(horizontal: 36, vertical: 14),
  };

  static const Map<AppButtonSize, TextStyle> textStyle = {
    AppButtonSize.small: AppTextStyles.bodyT500,
    AppButtonSize.medium: AppTextStyles.bodyS400,
    AppButtonSize.large: AppTextStyles.bodyM500,
  };

  static Color background(AppButtonType type, AppButtonState state) {
    switch (type) {
      case AppButtonType.fill:
        switch (state) {
          case AppButtonState.normal:
            return AppColors.primary;
          case AppButtonState.hover:
            return AppColors.hardPrimary;
          case AppButtonState.disabled:
            return AppColors.softPrimary;
          case AppButtonState.loading:
            return AppColors.primary.withOpacity(0.8);
        }
      case AppButtonType.border:
        return AppColors.white;
      case AppButtonType.ghost:
        return AppColors.greenGray05;
    }
  }

  static Color textColor(AppButtonType type, AppButtonState state) {
    switch (type) {
      case AppButtonType.fill:
        return AppColors.white;
      case AppButtonType.border:
      case AppButtonType.ghost:
        if (state == AppButtonState.disabled) return AppColors.gray4;
        return AppColors.primary;
    }
  }

  static BoxBorder? border(AppButtonType type, AppButtonState state) {
    if (type == AppButtonType.border) {
      return Border.all(
        color: state == AppButtonState.hover
            ? AppColors.hardPrimary
            : AppColors.primary,
        width: 2,
      );
    }
    return null;
  }

  static BorderRadius get radius => AppRadii.element;
}
