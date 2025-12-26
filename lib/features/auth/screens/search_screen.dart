import 'package:flutter/material.dart';
import 'package:shopery/components/atoms/custom_section.dart';
import 'package:shopery/features/search_feature/components/atoms/search_text_field.dart';
import 'package:shopery/features/search_feature/components/atoms/popular_searches.dart';
import 'package:shopery/styles/app_colors.dart';
import 'package:shopery/styles/app_text_styles.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Search",
          style: AppTextStyles.bodyM500.copyWith(
            color: AppColors.gray9,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  SearchField(),
                  SizedBox(height: 25),
                  CustomSection(
                    title: "Popular Searches",
                    actionText: "clear All",
                  ),
                  PopularSearches(title: "Jeans"),
                  PopularSearches(title: "T-Shirts"),
                  PopularSearches(title: "Sneakers"),
                  PopularSearches(title: "Watches"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
