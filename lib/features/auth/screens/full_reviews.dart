import 'package:flutter/material.dart';

class FullReviewsScreen extends StatelessWidget {
  const FullReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Reviews"),
      ),
      body: ListView(
        children: [
          _review("Great shopping experience!", "Sara", 5),
          _review("Good material", "Omar", 4),
          _review("Fast shipping!", "Ahmed", 5),
          _review("Very nice product!", "Heba", 5),
          _review("Not bad", "Ali", 3),
        ],
      ),
    );
  }

  Widget _review(String text, String name, int stars) {
    return ListTile(
      title: Text(text),
      subtitle: Text(name),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(5, (i) {
          return Icon(
            Icons.star,
            size: 18,
            color: i < stars ? Colors.amber : Colors.grey,
          );
        }),
      ),
    );
  }
}
