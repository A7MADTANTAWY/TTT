import 'package:flutter/material.dart';
import 'package:shopery/styles/app_colors.dart';
import 'package:shopery/styles/app_text_styles.dart';

class PopularSearches extends StatelessWidget {
  final String title;
  const PopularSearches({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: AppTextStyles.bodyL500.copyWith(
                  color: AppColors.gray7,
                  fontWeight: FontWeight.bold,
                ),
              ),
              CircleAvatar(
                backgroundColor: AppColors.gray3,
                radius: 12,
                child: CircleAvatar(
                  backgroundColor: AppColors.white,
                  radius: 10,
                  child: Icon(Icons.close, size: 12, color: AppColors.gray3),
                ),
              ),
            ],
          ),
          Divider(),
        ],
      ),
    );
  }
}
