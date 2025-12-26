import 'package:flutter/material.dart';
import 'package:shopery/features/home_feature/components/atoms/category_model.dart';
import 'package:shopery/components/atoms/custom_section.dart';
import 'package:shopery/features/home_feature/components/molecules/image_carousel.dart';
import 'package:shopery/features/search_feature/components/atoms/search_text_field.dart';
import 'package:shopery/features/home_feature/components/atoms/sliver_app_bar.dart';
import 'package:shopery/features/home_feature/components/molecules/category_list.dart';
import 'package:shopery/components/molecules/custom_sliver_grid.dart';
import 'package:shopery/styles/app_colors.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<CategoryModel> categories = [
    CategoryModel(title: 'Fashion', image: 'assets/images/dress-05.png'),
    CategoryModel(title: 'Fitness', image: 'assets/images/Gym.png'),
    CategoryModel(title: 'Living', image: 'assets/images/sofa-01.png'),
    CategoryModel(title: 'Games', image: 'assets/images/gaming-pad-01 1.png'),
    CategoryModel(title: "Office ", image: "assets/images/stationery 1.png"),
    CategoryModel(title: 'Search', image: 'assets/images/search.png'),
  ];

  final List<String> images = [
    'assets/images/ads-for-ecommerce-1.jpg',
    'assets/images/ads-for-ecommerce-1.jpg',
    'assets/images/ads-for-ecommerce-1.jpg',
    'assets/images/ads-for-ecommerce-1.jpg',
    'assets/images/ads-for-ecommerce-1.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 30)),
          CustomSliverAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                children: [
                  SearchField(),
                  CustomSection(title: 'Category', actionText: "View All"),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: CategoryList(categories: categories)),
          SliverToBoxAdapter(child: ImageCarousel(images: images)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: CustomSection(title: 'Hot Deals'),
            ),
          ),

          MySliverGridPage(),
        ],
      ),
    );
  }
}
