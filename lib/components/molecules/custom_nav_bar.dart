import 'package:flutter/material.dart';
import 'package:shopery/components/atoms/nav_item_model.dart';
import 'package:shopery/styles/app_colors.dart';

class CustomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<NavItem> elements;

  const CustomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.elements,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Colors.white,
      elevation: 0,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: Colors.grey,
      selectedLabelStyle: const TextStyle(fontSize: 14),
      unselectedLabelStyle: const TextStyle(fontSize: 14),
      currentIndex: currentIndex,
      onTap: onTap,
      items: elements.asMap().entries.map((entry) {
        int index = entry.key;
        NavItem item = entry.value;
        return BottomNavigationBarItem(
          icon: Image.asset(
            item.iconPath,
            width: 24,
            height: 24,
            color: currentIndex == index ? AppColors.primary : AppColors.gray4,
          ),
          label: item.label,
        );
      }).toList(),
    );
  }
}
