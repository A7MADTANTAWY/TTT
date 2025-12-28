import 'package:flutter/material.dart';
import 'package:shopery/features/product_details_feature/components/molecules/color_selected%20copy.dart';
import 'package:shopery/features/product_details_feature/components/molecules/product_description.dart';
import 'package:shopery/features/product_details_feature/components/molecules/size.selected.dart';
import 'package:shopery/features/product_details_feature/model/data.dart';


class ProductOptionsSection extends StatelessWidget {
  final int selectedSize;
  final int selectedColor;
  final Function(int) onSizeSelected;
  final Function(int) onColorSelected;
  final List<Color> colors;

  const ProductOptionsSection({
    super.key,
    required this.selectedSize,
    required this.selectedColor,
    required this.onSizeSelected,
    required this.onColorSelected,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: const ProductDescription(),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 80),
          child: SizeSelector(
            selectedSize: selectedSize,
            onSizeSelected: onSizeSelected,
            sizeLabels: ProductData.sizeLabels, // ← إصلاح الخطأ فقط
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 80),
          child: ColorSelector(
            selectedColor: selectedColor,
            onColorSelected: onColorSelected,
            colors: colors,
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
