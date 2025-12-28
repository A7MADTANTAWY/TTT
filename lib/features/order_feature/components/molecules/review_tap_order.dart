import 'package:flutter/material.dart';
import 'package:shopery/features/order_feature/components/atoms/review_order_item.dart';
import 'package:shopery/features/order_feature/screens/empty_orders_screen.dart';

class ReviewTab extends StatelessWidget {
  const ReviewTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data for review orders
    final List<Map<String, dynamic>> reviewOrders = [
      {
        "productName": "Premium Quality",
        "size": "XL",
        "price": "\$70.55",
        "hasReview": false,
        "imageUrl":
            "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=400&fit=crop",
      },
      {
        "productName": "Red Blazer",
        "size": "XL",
        "price": "\$70.55",
        "hasReview": false,
        "imageUrl":
            "https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400&h=400&fit=crop",
      },
      {
        "productName": "women Sunglass",
        "size": "XL",
        "price": "\$70.55",
        "hasReview": true,
        "imageUrl":
            "https://images.unsplash.com/photo-1511499767150-a48a237ac008?w=400&h=400&fit=crop",
      },
      {
        "productName": "Product Name",
        "size": "XL",
        "price": "\$70.55",
        "hasReview": true,
        "imageUrl":
            "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400&h=400&fit=crop",
      },
    ];

    if (reviewOrders.isEmpty) {
      return const EmptyOrdersScreen();
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: reviewOrders.length,
      itemBuilder: (context, index) {
        final order = reviewOrders[index];
        return ReviewOrderItem(
          productName: order["productName"],
          size: order["size"],
          price: order["price"],
          buttonText: order["hasReview"] ? "See Review" : "Add Review",
          hasReview: order["hasReview"],
          imageUrl: order["imageUrl"],
        );
      },
    );
  }
}
