import 'package:flutter/material.dart';

class TrackOrderScreen extends StatelessWidget {
  const TrackOrderScreen({super.key});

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
          "Track Order",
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
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          children: [
            // Order Status Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Order Status",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.close, color: Colors.black),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Timeline Items List
            Expanded(
              child: ListView(
                children: const [
                  _StatusItem(
                    title: "Packing",
                    subtitle: "Suite 756 031 Ines Riverway, Rhiannonchester",
                    isActive: true,
                    isCompleted: true,
                  ),
                  _StatusItem(
                    title: "Picked",
                    subtitle: "3 / 621 Juvenal Ridge, Port Vestachester",
                    isActive: true,
                    isCompleted: true,
                  ),
                  _StatusItem(
                    title: "In Transit",
                    subtitle: "0 / 77 Purdy Crescent, West Arthur",
                    isActive: true,
                    isCompleted: false,
                    isDashedObj: true,
                  ),
                  _StatusItem(
                    title: "Delivered",
                    subtitle: "Level 5 05 Favian Parkway, East Macie",
                    isActive: false,
                    isCompleted: false,
                    isLast: true,
                  ),
                ],
              ),
            ),

            // Courier Info Card (Bottom)
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(top: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: Color(0xFF4CAF50),
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Jacob Jones",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          "Delivery Guy",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.call, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _StatusItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isActive;
  final bool isCompleted;
  final bool isLast;
  final bool isDashedObj;

  const _StatusItem({
    required this.title,
    required this.subtitle,
    required this.isActive,
    // ignore: unused_element
    this.isCompleted = false,
    this.isLast = false,
    this.isDashedObj = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Connector Line
        if (!isLast)
          Positioned(
            top: 24,
            left: 11, // Center of the 24px wide dot
            bottom: 0,
            width: 2,
            child: isDashedObj
                ? CustomPaint(
                    painter: _DashedLinePainter(
                      color: const Color(0xFF4CAF50),
                    ),
                  )
                : Container(
                    color: isCompleted
                        ? const Color(0xFF4CAF50)
                        : const Color(0xFFE0E0E0),
                  ),
          ),

        // Content with padding for the next item
        Padding(
          padding: const EdgeInsets.only(bottom: 32.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dot
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: isCompleted && !isDashedObj
                      ? const Color(0xFF4CAF50)
                      : Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: (isActive || isCompleted)
                        ? const Color(0xFF4CAF50)
                        : const Color(0xFFE0E0E0),
                    width: (isCompleted && !isDashedObj) ? 0 : 2,
                  ),
                ),
                child: (isCompleted && !isDashedObj)
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : isActive
                        ? Center(
                            child: Container(
                              width: 12,
                              height: 12,
                              decoration: const BoxDecoration(
                                color: Color(0xFF4CAF50),
                                shape: BoxShape.circle,
                              ),
                            ),
                          )
                        : null,
              ),
              const SizedBox(width: 16),
              // Text Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isActive || isCompleted
                            ? Colors.black
                            : const Color(0xFFBDBDBD),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF888888),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;

  _DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    double startY = 0;
    const double dashHeight = 4;
    const double dashSpace = 4;

    while (startY < size.height) {
      canvas.drawLine(
        Offset(0, startY),
        Offset(0, startY + dashHeight),
        paint,
      );
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
