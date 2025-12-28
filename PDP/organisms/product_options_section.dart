import 'package:eco/PDP/components/color_selected.dart';
import 'package:eco/PDP/components/product_description.dart'
    show ProductDescription;
import 'package:eco/PDP/components/size.selected.dart';
import 'package:eco/pdp/data.dart';
import 'package:flutter/material.dart';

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
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: ProductDescription(),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 80),
          child: SizeSelector(
            selectedSize: selectedSize,
            onSizeSelected: onSizeSelected,
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 80),
          child: ColorSelector(
            selectedColor: selectedColor,
            onColorSelected: onColorSelected,
            colors: colors,
            colorNames: ProductData.colorNames, // ← الإضافة المطلوبة
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
