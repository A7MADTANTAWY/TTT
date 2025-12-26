import 'package:flutter/material.dart';
import 'package:shopery/features/PDP/component/bug/data.dart';
import 'package:shopery/features/PDP/component/pages/widgets/order_confirmation_overlay.dart';
import 'package:shopery/features/PDP/component/pages/widgets/product_header_section.dart';
import 'package:shopery/features/PDP/component/pages/widgets/product_options_section.dart';
import 'package:shopery/features/PDP/component/pages/widgets/reviews_section.dart';

class ProductDetailsPage extends StatefulWidget {
  const ProductDetailsPage({super.key});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int selectedSize = 2;
  int selectedColor = 0;
  bool isFavorite = false;
  bool showOrderConfirmation = false;

  List<Map<String, dynamic>> cartItems = [];
  List<Map<String, dynamic>> favorites = [];

  final List<Color> colors = [
    Colors.black,
    Colors.red.shade700,
    Colors.blue.shade700,
    Colors.grey.shade700,
    Colors.purple.shade700,
  ];

  void _toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
      String currentColorName = ProductData.colorNames[selectedColor];
      if (isFavorite) {
        favorites.add({
          "image": ProductData.images[selectedColor],
          "price": ProductData.prices[selectedSize],
          "title": "Men's Everyday Soft Crewneck T-Shirt",
          "color": currentColorName,
        });
      } else {
        favorites.removeWhere(
          (item) =>
              item["title"] == "Men's Everyday Soft Crewneck T-Shirt" &&
              item["color"] == currentColorName,
        );
      }
    });
  }

  void _addToCartAndContinue() {
    setState(() {
      showOrderConfirmation = false;
      cartItems.add({
        "image": ProductData.images[selectedColor],
        "price": ProductData.prices[selectedSize],
        "title": "Men's Everyday Soft Crewneck T-Shirt",
        "quantity": 1,
        "size": ProductData.sizeLabels[selectedSize],
        "color": ProductData.colorNames[selectedColor],
      });
    });
  }

  void _addToCartAndShowCart() {
    setState(() {
      showOrderConfirmation = false;
      cartItems.add({
        "image": ProductData.images[selectedColor],
        "price": ProductData.prices[selectedSize],
        "title": "Men's Everyday Soft Crewneck T-Shirt",
        "quantity": 1,
        "size": ProductData.sizeLabels[selectedSize],
        "color": ProductData.colorNames[selectedColor],
      });
    });
    // هنا يمكنك الانتقال إلى شاشة السلة
    // Navigator.push(context, MaterialPageRoute(builder: (_) => CartScreen(cartItems: cartItems)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Product Details",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ويدجيت رأس المنتج (أكبر ويدجيت)
                      ProductHeaderSection(
                        selectedSize: selectedSize,
                        selectedColor: selectedColor,
                        isFavorite: isFavorite,
                        onColorSelected: (index) {
                          setState(() {
                            selectedColor = index;
                          });
                        },
                        onToggleFavorite: _toggleFavorite,
                        colors: colors,
                      ),

                      // ويدجيت خيارات المنتج
                      ProductOptionsSection(
                        selectedSize: selectedSize,
                        selectedColor: selectedColor,
                        onSizeSelected: (index) {
                          setState(() {
                            selectedSize = index;
                          });
                        },
                        onColorSelected: (index) {
                          setState(() {
                            selectedColor = index;
                          });
                        },
                        colors: colors,
                      ),
                      const SizedBox(height: 16),

                      // ويدجيت قسم المراجعات
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: const ReviewsScreen(),
                      ),

                      const SizedBox(height: 33),
                    ],
                  ),
                ),
              ),

              // زر إضافة إلى السلة
              Container(
                padding: const EdgeInsets.fromLTRB(16, 45, 16, 33),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(
                    top: BorderSide(color: Colors.grey.shade300, width: 1),
                  ),
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4CAF50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 3,
                    ),
                    onPressed: () {
                      setState(() {
                        showOrderConfirmation = true;
                      });
                    },
                    child: const Text(
                      "Add to Cart",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          // ويدجيت تأكيد الطلب
          OrderConfirmationOverlay(
            showOrderConfirmation: showOrderConfirmation,
            selectedSize: selectedSize,
            selectedColor: selectedColor,
            onClose: () {
              setState(() {
                showOrderConfirmation = false;
              });
            },
            onShowCart: _addToCartAndShowCart,
            onContinueShopping: _addToCartAndContinue,
          ),
        ],
      ),
    );
  }
}
