import 'package:flutter/material.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "My Account",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // PROFILE INFO
            const Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundImage: AssetImage('images/profile.jpg'),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Doaa Fouly",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "doaa@gmail.com",
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // SECTIONS
            _buildSection(
              icon: Icons.shopping_bag_outlined,
              text: "My Orders",
              onTap: () {},
            ),
            _buildSection(
              icon: Icons.favorite_border,
              text: "My Favorites",
              onTap: () {},
            ),
            _buildSection(
              icon: Icons.shopping_cart_outlined,
              text: "My Cart",
              onTap: () {},
            ),
            _buildSection(
              icon: Icons.settings,
              text: "Settings",
              onTap: () {},
            ),
            _buildSection(
              icon: Icons.info_outline,
              text: "About App",
              onTap: () {},
            ),
            _buildSection(
              icon: Icons.logout,
              text: "Logout",
              onTap: () {},
              isRed: true,
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // WIDGET FOR EACH ROW
  Widget _buildSection(
      {required IconData icon,
      required String text,
      required Function onTap,
      bool isRed = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => onTap(),
        child: Row(
          children: [
            Icon(icon, color: isRed ? Colors.red : Colors.black54),
            const SizedBox(width: 12),
            Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isRed ? Colors.red : Colors.black,
              ),
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
