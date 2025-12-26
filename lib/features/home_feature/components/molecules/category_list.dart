import 'package:flutter/material.dart';
import 'package:shopery/features/home_feature/components/atoms/category_model.dart';
import 'package:shopery/features/home_feature/components/atoms/custom_category.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({super.key, required this.categories});

  final List<CategoryModel> categories;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SizedBox(
        height: 100,
        child: ListView.builder(
          itemCount: categories.length,
          itemBuilder: (_, index) {
            return index == 0
                ? Padding(
                    padding: const EdgeInsets.only(left: 18.0),
                    child: CustomCategory(categoryModel: categories[index]),
                  )
                : CustomCategory(categoryModel: categories[index]);
          },
          scrollDirection: Axis.horizontal,
        ),
      ),
    );
  }
}
