
import 'package:flutter/material.dart';
import 'package:shopery/features/order_feature/components/atoms/order_item.dart';
import 'package:shopery/features/order_feature/screens/empty_orders_screen.dart';
import 'package:shopery/features/order_feature/screens/track_order_screen.dart';

class OngoingTab extends StatelessWidget {
  const OngoingTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data for ongoing orders
    final List<Map<String, dynamic>> ongoingOrders = [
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
        "price": "\$70.55",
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

    if (ongoingOrders.isEmpty) {
      return const EmptyOrdersScreen();
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: ongoingOrders.length,
      itemBuilder: (context, index) {
        final order = ongoingOrders[index];
        return OrderItem(
          productName: order["productName"],
          size: order["size"],
          price: order["price"],
          status: "Track Order",
          statusColor: const Color(0xFF4CAF50),
          imageUrl: order["imageUrl"],
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const TrackOrderScreen()),
            );
          },
        );
      },
    );
  }
}
