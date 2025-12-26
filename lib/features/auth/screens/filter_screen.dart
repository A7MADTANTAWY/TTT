import 'package:flutter/material.dart';
import 'package:shopery/components/atoms/custom_section.dart';
import 'package:shopery/features/filter_feature/components/atoms/category_tile.dart';
import 'package:shopery/features/filter_feature/components/atoms/rating_tile.dart';
import 'package:shopery/styles/app_colors.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  final tags = [
    "Fashion",
    "Electronics",
    "Sports",
    "Shoes",
    "Bags",
    "Gaming",
    "Kids",
    "Furniture",
  ];

  List<String> selectedTags = [];

  int selectedRating = 0;

  final ratingOptions = [1, 2, 3, 4, 5];

  RangeValues priceRange = const RangeValues(50, 300);

  int selectedIndex = 0;

  final categories = [
    "Sports",
    "Technology",
    "Politics",
    "Health",
    "Education",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 50),

                    /// ----------------------  ALL CATEGORIES  ----------------------
                    CustomSection(title: "All Categories"),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        return CategoryTile(
                          title: categories[index],
                          isSelected: selectedIndex == index,
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                        );
                      },
                    ),

                    /// ----------------------  PRICE  ----------------------
                    CustomSection(title: "Price"),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RangeSlider(
                            values: priceRange,
                            min: 0,
                            max: 1000,
                            activeColor: AppColors.primary,
                            inactiveColor: AppColors.gray2,
                            onChanged: (values) {
                              setState(() {
                                priceRange = values;
                              });
                            },
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Price:  ${priceRange.start.toInt()} - ${priceRange.end.toInt()}",
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              // زرار All Prices
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    priceRange = const RangeValues(0, 1000);
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text(
                                    "All Prices",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    /// ----------------------  RATING  ----------------------
                    CustomSection(title: "Rating"),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: ratingOptions.length,
                      itemBuilder: (context, index) {
                        int rating = ratingOptions[index];
                        return RatingTile(
                          rating: rating,
                          isSelected: selectedRating == rating,
                          onTap: () {
                            setState(() {
                              selectedRating = rating;
                            });
                          },
                        );
                      },
                    ),

                    /// ----------------------  POPULAR TAGS  ----------------------
                    CustomSection(title: "Popular Tags"),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: tags.map((tag) {
                          final isSelected = selectedTags.contains(tag);
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                if (isSelected) {
                                  selectedTags.remove(tag);
                                } else {
                                  selectedTags.add(tag);
                                }
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.gray1,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.primary
                                      : AppColors.gray1,
                                ),
                              ),
                              child: Text(
                                tag,
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.black87,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
