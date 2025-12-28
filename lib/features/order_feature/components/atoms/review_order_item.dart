
import 'package:flutter/material.dart';
import 'package:shopery/features/order_feature/components/organism/add_review_bottmsheet.dart';
import 'package:shopery/features/product_details_feature/components/atoms/see_review_bottom.dart';

class ReviewOrderItem extends StatelessWidget {
  final String productName;
  final String size;
  final String price;
  final String buttonText;
  final bool hasReview;
  final String imageUrl;

  const ReviewOrderItem({
    super.key,
    required this.productName,
    required this.size,
    required this.price,
    required this.buttonText,
    required this.hasReview,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 4,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة المنتج
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage(imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // اسم المنتج
                Text(
                  productName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 8),

                // الحجم وزر المراجعة (في نفس السطر)
                Row(
                  children: [
                    Text(
                      "Size : $size",
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    const Spacer(),
                    // زر Add Review أو See Review
                    if (hasReview)
                      // See Review - بدون خلفية
                      InkWell(
                        onTap: () {
                          SeeReviewBottomSheet.show(
                            context: context,
                            productName: productName,
                            size: size,
                            price: price,
                            imageUrl: imageUrl,
                          );
                        },
                        child: Text(
                          buttonText,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      )
                    else
                      // Add Review - مع خلفية سماوية
                      InkWell(
                        onTap: () {
                          AddReviewBottomSheet.show(
                            context: context,
                            productName: productName,
                            size: size,
                            price: price,
                            imageUrl: imageUrl,
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE3F2FD),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            buttonText,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 8),

                // السعر
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
