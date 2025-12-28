import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // Configurable state for each setting
  bool _generalNotifications = true;
  bool _sound = true;
  bool _vibrate = false;
  bool _specialOffers = true;
  bool _promoAndDiscounts = true;
  bool _payments = false;
  bool _cashback = false;
  bool _appUpdates = true;
  bool _newServiceAvailable = false;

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
          "Notifications",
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
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSwitchItem(
            "General Notifications",
            _generalNotifications,
            (val) => setState(() => _generalNotifications = val),
          ),
          _buildSwitchItem(
            "Sound",
            _sound,
            (val) => setState(() => _sound = val),
          ),
          _buildSwitchItem(
            "Vibrate",
            _vibrate,
            (val) => setState(() => _vibrate = val),
          ),
          _buildSwitchItem(
            "Special Offers",
            _specialOffers,
            (val) => setState(() => _specialOffers = val),
          ),
          _buildSwitchItem(
            "Promo & Discounts",
            _promoAndDiscounts,
            (val) => setState(() => _promoAndDiscounts = val),
          ),
          _buildSwitchItem(
            "Payments",
            _payments,
            (val) => setState(() => _payments = val),
          ),
          _buildSwitchItem(
            "Cahback", // Keeping typo "Cahback" if user wants EXACTLY like screenshot? Screenshot says "Cahback".
            _cashback,
            (val) => setState(() => _cashback = val),
          ),
          _buildSwitchItem(
            "App Updates",
            _appUpdates,
            (val) => setState(() => _appUpdates = val),
          ),
          _buildSwitchItem(
            "New Service Available",
            _newServiceAvailable,
            (val) => setState(() => _newServiceAvailable = val),
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchItem(
    String title,
    bool value,
    ValueChanged<bool> onChanged, {
    bool isLast = false,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
              Transform.scale(
                scale: 0.8, // Adjust scale to match design look
                child: Switch(
                  value: value,
                  onChanged: onChanged,
                  activeColor: Colors.white,
                  activeTrackColor: Colors.black87, // Dark track for ON
                  inactiveThumbColor: Colors.white,
                  inactiveTrackColor: const Color(0xFFE0E0E0),
                  trackOutlineColor: MaterialStateProperty.resolveWith(
                    (states) => Colors.transparent,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (!isLast)
          const Divider(
            height: 1,
            thickness: 0.5,
            color: Color(0xFFEEEEEE),
          ),
      ],
    );
  }
}
