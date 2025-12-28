import 'package:eco/pdp/data.dart';
import 'package:flutter/material.dart';

class ProductDescription extends StatefulWidget {
  const ProductDescription({super.key});

  @override
  State<ProductDescription> createState() => _ProductDescriptionState();
}

class _ProductDescriptionState extends State<ProductDescription> {
  bool showMore = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Product Details",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          showMore
              ? ProductData.productDescription
              : "${ProductData.productDescription.substring(0, 150)}...",
          style: const TextStyle(
            fontSize: 15,
            color: Colors.grey,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => setState(() => showMore = !showMore),
          child: Text(
            showMore ? "Read Less" : "Read More",
            style: const TextStyle(
              fontSize: 15,
              color: Color(0xFF4CAF50),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
