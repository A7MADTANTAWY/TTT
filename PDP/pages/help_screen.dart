import 'package:eco/PDP/components/custom_nav_bar.dart';
import 'package:eco/PDP/pages/customer_service_screen.dart';
import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 20,
            color: Colors.black,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Help Center",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_outlined,
              color: Colors.black,
              size: 24,
            ),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildHelpItem(
                    context, Icons.headset_mic_outlined, "Customer Service"),
                const SizedBox(height: 16),
                _buildHelpItem(
                    context, Icons.chat_bubble_outline_outlined, "Whatsapp"),
                const SizedBox(height: 16),
                _buildHelpItem(context, Icons.language, "Website"),
                const SizedBox(height: 16),
                _buildHelpItem(context, Icons.facebook, "Facebook"),
                const SizedBox(height: 16),
                _buildHelpItem(context, Icons.alternate_email, "Twitter"),
                const SizedBox(height: 16),
                _buildHelpItem(context, Icons.camera_alt_outlined, "Instagram"),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomNavBar(
        currentIndex: 3, // Account tab selected
        onTap: (index) {
          // Navigation logic can be added here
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

  Widget _buildHelpItem(BuildContext context, IconData icon, String title) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEEEEE)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.black87, size: 24),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        onTap: () {
          if (title == "Customer Service") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CustomerServiceScreen()),
            );
          }
        },
      ),
    );
  }
}
