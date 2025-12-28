import 'package:flutter/material.dart';
import 'package:eco/PDP/pages/product_details.dart';
import 'package:eco/PDP/dubg/favorit.dart';
import 'package:eco/PDP/components/custom_nav_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const ProductDetailsPage(),
    const FavoriteScreen(
      favoriteItems: [
        {
          'image': 'assets/images/DNzqAHSQuFJwqUNW.webp',
          'title': 'Product 1',
          'price': 29.99,
        },
        {
          'image': 'assets/images/DNzqAHSQuFJwqUNW.webp',
          'title': 'Product 2',
          'price': 49.99,
        },
      ],
    ),
    const ProductDetailsPage(),
    //AccountScreen(),
    // CartScreen(cartItems: cartItems),
    // AccountScreen(),

    // HomeScreen(),
    // FavoritesScreen(),
    // CartScreen(),
    // AccountScreen(),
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
          NavItem(label: 'Home', icon: Icons.home),
          NavItem(label: 'Favorites', icon: Icons.favorite_border),
          NavItem(label: 'Cart', icon: Icons.shopping_cart_outlined),
          NavItem(label: 'Account', icon: Icons.person_outline),
        ],
      ),
    );
  }
}
