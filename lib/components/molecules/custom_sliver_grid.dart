import 'package:flutter/material.dart';
import 'package:shopery/components/molecules/product_card.dart';

class MySliverGridPage extends StatelessWidget {
  final List<String> items = List.generate(20, (index) => 'Item $index');

  MySliverGridPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.only(
        left: 18,
        right: 18,
        bottom: 18,
      ), // هنا تحط البادنج

      sliver: SliverGrid.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // عدد الأعمدة
          mainAxisSpacing: 10, // المسافة الرأسية بين العناصر
          crossAxisSpacing: 10, // المسافة الأفقية بين العناصر
          childAspectRatio: 0.6, // نسبة العرض/الارتفاع لكل عنصر
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ProductCard();
        },
      ),
    );
  }
}
