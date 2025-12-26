import 'package:flutter/material.dart';
import '../../../styles/app_colors.dart';
import '../../../styles/app_radii.dart';
import '../../../styles/app_text_styles.dart';

class AppInputField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController? controller;
  final bool isDark;
  final bool isPassword;
  final TextInputType keyboardType;
  final Function(String)? onChanged;

  const AppInputField({
    super.key,
    required this.label,
    required this.hint,
    this.controller,
    this.isDark = false,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = isDark ? AppColors.white : AppColors.gray9;
    final hintColor = isDark ? AppColors.gray3 : AppColors.gray5;
    final background = isDark ? AppColors.gray8 : AppColors.white;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Text(
          label,
          style: AppTextStyles.bodyS400.copyWith(
            color: textColor,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),

        // Input Field
        TextField(
          controller: controller,
          onChanged: onChanged,
          obscureText: isPassword,
          keyboardType: keyboardType,
          style: AppTextStyles.bodyM500.copyWith(color: textColor),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.bodyS400.copyWith(color: hintColor),
            filled: true,
            fillColor: background,
            border: OutlineInputBorder(
              borderRadius: AppRadii.innerElement,
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppRadii.innerElement,
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppRadii.innerElement,
              borderSide: BorderSide(color: AppColors.primary, width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }
}
