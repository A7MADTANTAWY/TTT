import 'package:eco/PDP/components/LogoutDialog.dart'; // تأكد أن هذا هو المسار الصحيح
import 'package:eco/PDP/pages/help_screen.dart';
import 'package:eco/PDP/pages/invite.dart';
import 'package:eco/PDP/pages/notifications.dart';
import 'package:eco/PDP/pages/order_screen.dart';
import 'package:eco/PDP/pages/payment_screen.dart';
import 'package:eco/PDP/pages/privacy_screen.dart';
import 'package:eco/PDP/pages/profail.dart';
import 'package:eco/PDP/pages/seller_screen.dart';
import 'package:flutter/material.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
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
          "Account",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          Icon(
            Icons.notifications,
            color: Colors.grey[600],
          )
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          /// FIRST ITEM — YOUR PROFILE
          _buildItem(
            context,
            Icons.person,
            "Your Profile",
            const ProfileScreen(),
          ),

          _buildItem(
            context,
            Icons.document_scanner,
            "My Orders",
            const OrdersScreen(),
          ),

          _buildItem(
            context,
            Icons.credit_card_outlined,
            "Payment Methods",
            const PaymentScreen(),
          ),

          _buildItem(
            context,
            Icons.notifications_outlined,
            "Notifications",
            const NotificationsScreen(),
          ),

          _buildItem(
            context,
            Icons.lock_outline,
            "Privacy Policy",
            const PrivacyScreen(),
          ),

          _buildItem(
            context,
            Icons.help_outline,
            "Help Center",
            const HelpScreen(),
          ),

          _buildItem(
            context,
            Icons.person_add_outlined,
            "Invite Friends",
            const InviteScreen(),
          ),

          _buildItem(
            context,
            Icons.store_mall_directory_outlined,
            "Become a seller",
            const SellerScreen(),
          ),

          const SizedBox(height: 20),

          /// LOGOUT
          InkWell(
            onTap: () {
              showLogoutDialog(
                context,
                onConfirm: () {
                  // تنفيذ عملية تسجيل الخروج مباشرة
                  // بدلاً من الانتقال إلى شاشة أخرى
                  _performLogout(context);
                },
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: Row(
                children: [
                  Icon(
                    Icons.power_settings_new_sharp,
                    size: 25,
                    color: Colors.red.shade600,
                  ),
                  const SizedBox(width: 25),
                  Expanded(
                    child: Text(
                      "Log Out",
                      style: TextStyle(
                        color: Colors.red.shade600,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// دالة تنفيذ تسجيل الخروج
  void _performLogout(BuildContext context) {
    // 1. إزالة بيانات المستخدم من SharedPreferences أو أي مخزن
    // 2. الانتقال إلى شاشة تسجيل الدخول
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/login', // تأكد من وجود هذا الاسم في routes
      (route) => false,
    );

    // أو إذا كنت تستخدم Authentication:
    // Provider.of<AuthProvider>(context, listen: false).logout();
  }

  /// SINGLE ITEM ROW — EXACT LIKE FIGMA SCREEN
  Widget _buildItem(
      BuildContext context, IconData icon, String title, Widget screen) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Row(
              children: [
                Icon(icon, size: 25, color: Colors.black87),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1, thickness: .3),
      ],
    );
  }
}
