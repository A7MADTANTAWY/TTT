import 'package:flutter/material.dart';
import 'package:shopery/features/filter_feature/components/atoms/category_tile.dart';

class CategoryTileList extends StatelessWidget {
  final List<String> categories;
  final int selectedIndex;
  final Function(int) onCategorySelected;
  const CategoryTileList({super.key, required this.categories, required this.selectedIndex, required this.onCategorySelected});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return CategoryTile(
          title: categories[index],
          isSelected: selectedIndex == index,
          onTap: onCategorySelected(index)
        );
      },
    );
  }
}
