import 'package:flutter/material.dart';

class ProductDetailsPage extends StatefulWidget {
  const ProductDetailsPage({super.key});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  // مصفوفة الأسعار (حسب اللون + الحجم)
  Map<String, Map<String, double>> priceMatrix = {
    "Black": {"S": 30.0, "M": 31.0, "L": 32.0, "XL": 33.0},
    "Red": {"S": 32.0, "M": 33.0, "L": 34.0, "XL": 35.0},
    "Blue": {"S": 28.0, "M": 29.0, "L": 30.0, "XL": 31.0},
    "Purple": {"S": 31.0, "M": 32.0, "L": 33.0, "XL": 34.0},
  };

  // اللون المختار
  String selectedColor = "Black";

  // الحجم المختار
  String selectedSize = "M";

  // قائمة الأحجام
  List<String> sizes = ["S", "M", "L", "XL"];

  // صورة المنتج
  final String productImage =
      "https://images.pexels.com/photos/298863/pexels-photo-298863.jpeg";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Details"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // صورة المنتج
              Center(
                child: Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.grey.shade200,
                    image: DecorationImage(
                      image: NetworkImage(productImage),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // السعر يتغير
              Text(
                "\$${priceMatrix[selectedColor]![selectedSize]!.toStringAsFixed(2)}",
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // اختيار اللون
              const Text(
                "Select Color:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Row(
                children: priceMatrix.keys.map((color) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedColor = color;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: selectedColor == color
                              ? Colors.green
                              : Colors.grey,
                          width: 2,
                        ),
                      ),
                      child: CircleAvatar(
                        radius: 14,
                        backgroundColor: _getColorFromName(color),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 25),

              // اختيار الحجم
              const Text(
                "Select Size:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Row(
                children: sizes.map((size) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedSize = size;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color:
                              selectedSize == size ? Colors.green : Colors.grey,
                          width: 2,
                        ),
                      ),
                      child: Text(
                        size,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 35),

              // زر Add to cart
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.green,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Added to cart successfully!"),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  child: const Text(
                    "Add to Cart",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favorite",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }

  // دالة ترجّع اللون الحقيقي
  Color _getColorFromName(String name) {
    switch (name) {
      case "Black":
        return Colors.black;
      case "Red":
        return Colors.red;
      case "Blue":
        return Colors.blue;
      case "Purple":
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }
}
