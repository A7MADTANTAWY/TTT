import 'package:flutter/material.dart';
import 'package:shopery/styles/app_colors.dart';

class RatingTile extends StatelessWidget {
  final int rating;
  final bool isSelected;
  final VoidCallback onTap;

  const RatingTile({
    super.key,
    required this.rating,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Checkbox(
        value: isSelected,
        onChanged: (value) => onTap(),
        activeColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      title: Row(
        children: [
          Row(
            children: List.generate(
              rating,
              (i) => const Icon(Icons.star, color: Colors.amber, size: 20),
            ),
          ),
          const SizedBox(width: 8),
          Text("$rating Stars"),
        ],
      ),
    );
  }
}
