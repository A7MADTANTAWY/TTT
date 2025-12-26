import 'package:flutter/material.dart';
import 'package:shopery/styles/app_colors.dart';
import 'package:shopery/styles/app_text_styles.dart';

class CustomSliverAppBar extends StatelessWidget {
  const CustomSliverAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppColors.white,
      pinned: false,
      floating: false,
      expandedHeight: 50,
      flexibleSpace: FlexibleSpaceBar(
        background: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Location',
                    style: AppTextStyles.bodyM500.copyWith(
                      color: AppColors.gray3,
                    ),
                  ),
                  Text(
                    'Dhaka,Bangladesh',
                    style: AppTextStyles.bodyM500.copyWith(
                      color: AppColors.gray9,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {},
                child: Image.asset(
                  'assets/images/notifaction.png',
                  width: 40,
                  height: 40,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
