import 'package:flutter/material.dart';

class ColorSelector extends StatelessWidget {
  final int selectedColor;
  final Function(int) onColorSelected;
  final List<Color> colors;
  final List<String> colorNames; // ← إضافة

  const ColorSelector({
    super.key,
    required this.selectedColor,
    required this.onColorSelected,
    required this.colors,
    required this.colorNames, // ← إضافة
  });

  @override
  Widget build(BuildContext context) {
    String currentColorName = colorNames[selectedColor];
    Color currentColor = colors[selectedColor];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Select Color:",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: currentColor,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text(
                currentColorName,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(colors.length, (index) {
                  return GestureDetector(
                    onTap: () => onColorSelected(index),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: colors[index],
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: selectedColor == index
                              ? Colors.black
                              : Colors.transparent,
                          width: 3,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.3),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
