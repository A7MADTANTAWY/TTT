import 'package:flutter/material.dart';
import 'package:shopery/features/product_details_feature/model/data.dart';

class OrderConfirmationOverlay extends StatelessWidget {
  final bool showOrderConfirmation;
  final int selectedSize;
  final int selectedColor;
  final Function() onClose;
  final Function() onShowCart;
  final Function() onContinueShopping;

  const OrderConfirmationOverlay({
    super.key,
    required this.showOrderConfirmation,
    required this.selectedSize,
    required this.selectedColor,
    required this.onClose,
    required this.onShowCart,
    required this.onContinueShopping,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Overlay background
        if (showOrderConfirmation)
          Positioned.fill(
            child: GestureDetector(
              onTap: onClose,
              child: Container(
                color: Colors.black.withValues(alpha: 0.0),
              ),
            ),
          ),

        // Confirmation Card
        if (showOrderConfirmation)
          Positioned(
            bottom: 20,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ⭐ Row: Image + "Added to cart" + product details
                  Row(
                    children: [
                      // Product Image
                      Container(
                        width: 55,
                        height: 55,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: NetworkImage(
                              ProductData.images[selectedColor],
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      // Text Column: Added to cart + product name
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Added to cart",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Men's Everyday Soft Crewneck T-Shirt • "
                              "${ProductData.sizeLabels[selectedSize]} • "
                              "${ProductData.colorNames[selectedColor]}",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Buttons Row
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: onShowCart,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            "Show the Cart",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: onContinueShopping,
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.green),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            foregroundColor: Colors.green,
                          ),
                          child: const Text(
                            "Continue shopping",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
