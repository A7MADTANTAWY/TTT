import 'package:flutter/material.dart';
import 'package:shopery/components/atoms/nav_item_model.dart';
import 'package:shopery/components/molecules/custom_nav_bar.dart';
import 'package:shopery/features/account_feature/screens/account.dart';
import 'package:shopery/features/auth/screens/home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    HomeScreen(),
    Container(),
    Container(),
    AccountScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: CustomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        elements: [
          NavItem(label: 'Home', iconPath: 'assets/images/home icon.png'),
          NavItem(label: 'Favorites', iconPath: 'assets/images/saved icon.png'),
          NavItem(label: 'Cart', iconPath: 'assets/images/shopping-cart.png'),
          NavItem(label: 'Account', iconPath: 'assets/images/user icon.png'),
        ],
      ),
    );
  }
}
