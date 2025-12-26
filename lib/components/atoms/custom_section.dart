import 'package:flutter/material.dart';
import 'package:shopery/styles/app_colors.dart';
import 'package:shopery/styles/app_text_styles.dart';

class CustomSection extends StatelessWidget {
  final String title;
  final String? actionText;

  const CustomSection({super.key, required this.title, this.actionText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: AppTextStyles.bodyXL500.copyWith(
              color: AppColors.gray9,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            actionText ?? '',
            style: AppTextStyles.bodyM500.copyWith(color: AppColors.gray6),
          ),
        ],
      ),
    );
  }
}
