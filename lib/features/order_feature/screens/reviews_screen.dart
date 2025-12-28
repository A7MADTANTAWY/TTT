import 'package:flutter/material.dart';
import 'package:shopery/features/product_details_feature/screens/full_reviews.dart';

class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reviews & Ratings"),
      ),
      body: ListView(
        children: [
          _reviewTile("Great shopping experience!", "Mona", 5),
          _reviewTile("Amazing quality!", "Yasser", 4),
          _reviewTile("Fantastic buying journey!", "Mohamed", 5),
          const SizedBox(height: 20),
          Center(
            child: TextButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const FullReviewsScreen()));
              },
              child: const Text("See All Reviews"),
            ),
          )
        ],
      ),
    );
  }

  Widget _reviewTile(String text, String name, int stars) {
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
