// product_image_carousel.dart

import 'package:flutter/material.dart';
import 'package:shopery/features/product_details_feature/model/data.dart';

class ProductImageCarousel extends StatelessWidget {
  final int selectedColor;
  final Function(int) onColorSelected;

  const ProductImageCarousel({
    super.key,
    required this.selectedColor,
    required this.onColorSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: ProductData.images.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => onColorSelected(index),
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  width: 2,
                  color: selectedColor == index
                      ? const Color(0xFF4CAF50)
                      : Colors.grey.shade300,
                ),
                image: DecorationImage(
                  image: NetworkImage(ProductData.images[index]),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
