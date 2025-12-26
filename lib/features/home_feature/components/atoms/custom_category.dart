import 'package:flutter/material.dart';
import 'package:shopery/features/home_feature/components/atoms/category_model.dart';
import 'package:shopery/styles/app_colors.dart';
import 'package:shopery/styles/app_text_styles.dart';

class CustomCategory extends StatelessWidget {
  final CategoryModel categoryModel;

  const CustomCategory({super.key, required this.categoryModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.categoryCard,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(categoryModel.image, width: 32, height: 32),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            categoryModel.title,
            style: AppTextStyles.bodyM500.copyWith(
              color: AppColors.gray9,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
