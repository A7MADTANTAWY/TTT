import 'package:eco/PDP/organisms/product_image_carousel.dart';
import 'package:eco/pdp/data.dart';
import 'package:flutter/material.dart';

class ProductHeaderSection extends StatelessWidget {
  final int selectedSize;
  final int selectedColor;
  final bool isFavorite;
  final Function(int) onColorSelected;
  final Function() onToggleFavorite;
  final List<Color> colors;

  const ProductHeaderSection({
    super.key,
    required this.selectedSize,
    required this.selectedColor,
    required this.isFavorite,
    required this.onColorSelected,
    required this.onToggleFavorite,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // الصورة الرئيسية
        Container(
          width: double.infinity,
          height: 380,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            image: DecorationImage(
              image: NetworkImage(ProductData.images[selectedColor]),
              fit: BoxFit.cover,
            ),
          ),
          child: Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: CircleAvatar(
                backgroundColor: Colors.white.withValues(alpha: 0.9),
                child: IconButton(
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.red : Colors.black,
                  ),
                  onPressed: onToggleFavorite,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),

        // ويدجيت الصور المصغرة
        ProductImageCarousel(
          selectedColor: selectedColor,
          onColorSelected: onColorSelected,
        ),
        const SizedBox(height: 20),

        // معلومات المنتج الأساسية
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Men's Everyday Soft Crewneck T-Shirt",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    "\$${ProductData.prices[selectedSize].toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 20,
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        "4.8/5",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "(${ProductData.reviews.length} Reviews)",
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
