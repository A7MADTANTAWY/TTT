import 'package:eco/pdp/data.dart';
import 'package:flutter/material.dart';

class SizeSelector extends StatelessWidget {
  final int selectedSize;
  final Function(int) onSizeSelected;

  const SizeSelector({
    super.key,
    required this.selectedSize,
    required this.onSizeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Select Size",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(ProductData.sizeLabels.length, (index) {
            return GestureDetector(
              onTap: () => onSizeSelected(index),
              child: Container(
                width: 60,
                height: 45,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: selectedSize == index
                      ? const Color(0xFF4CAF50).withValues(alpha: 0.1)
                      : Colors.white,
                  border: Border.all(
                    color: selectedSize == index
                        ? const Color(0xFF4CAF50)
                        : Colors.grey.shade300,
                    width: selectedSize == index ? 2 : 1,
                  ),
                ),
                child: Text(
                  ProductData.sizeLabels[index],
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: selectedSize == index
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: selectedSize == index
                        ? const Color(0xFF4CAF50)
                        : Colors.black,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
