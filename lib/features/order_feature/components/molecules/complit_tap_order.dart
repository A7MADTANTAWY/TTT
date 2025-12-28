
import 'package:flutter/material.dart';
import 'package:shopery/features/order_feature/components/atoms/order_item.dart';
import 'package:shopery/features/order_feature/screens/empty_orders_screen.dart';

class CompleteTab extends StatelessWidget {
  const CompleteTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data for completed orders
    final List<Map<String, dynamic>> completedOrders = [
      {
        "productName": "Premium Quality",
        "size": "XL",
        "price": "\$70.55",
        "imageUrl":
            "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=400&fit=crop",
      },
      {
        "productName": "Red Blazer",
        "size": "XL",
        "price": "\$70.55",
        "imageUrl":
            "https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400&h=400&fit=crop",
      },
      {
        "productName": "women Sunglass",
        "size": "XL",
        "price": "\$70.88",
        "imageUrl":
            "https://images.unsplash.com/photo-1511499767150-a48a237ac008?w=400&h=400&fit=crop",
      },
      {
        "productName": "Product Name",
        "size": "XL",
        "price": "\$70.55",
        "imageUrl":
            "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400&h=400&fit=crop",
      },
    ];

    if (completedOrders.isEmpty) {
      return const EmptyOrdersScreen();
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: completedOrders.length,
      itemBuilder: (context, index) {
        final order = completedOrders[index];
        return OrderItem(
          productName: order["productName"],
          size: order["size"],
          price: order["price"],
          status: "Delivered",
          statusColor: const Color(0xFF4CAF50),
          imageUrl: order["imageUrl"],
          onTap: () {
            // Handle navigation if needed
          },
        );
      },
    );
  }
}
