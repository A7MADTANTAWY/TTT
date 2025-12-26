// data.dart
class ProductData {
  static final List<String> images = [
    "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80",
    "https://images.unsplash.com/photo-1586790170083-2f9ceadc732d?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80",
    "https://images.unsplash.com/photo-1576566588028-4147f3842f27?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80",
    "https://images.unsplash.com/photo-1523381210434-271e8be1f52b?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80",
    "https://images.unsplash.com/photo-1552374196-c4e7ffc6e126?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80",
  ];

  static final List<Map<String, dynamic>> reviews = [
    {
      'name': 'Ahmed Mohamed',
      'rating': 5,
      'date': '3 days ago',
      'comment': 'Excellent product with great quality. Highly recommended.',
      'verified': true,
    },
    {
      'name': 'Sarah Ali',
      'rating': 4,
      'date': '1 week ago',
      'comment':
          'Good but the color is slightly different from the displayed image.',
      'verified': true,
    },
    {
      'name': 'Khaled Mahmoud',
      'rating': 5,
      'date': '5 days ago',
      'comment':
          'Excellent in all aspects. The fabric is soft and very comfortable.',
      'verified': false,
    },
    {
      'name': 'Fatma Hassan',
      'rating': 3,
      'date': '2 weeks ago',
      'comment': 'The size is slightly smaller than I expected.',
      'verified': true,
    },
    {
      'name': 'Youssef Ibrahim',
      'rating': 5,
      'date': '1 month ago',
      'comment':
          'Highly recommended. The price is suitable for the quality provided.',
      'verified': true,
    },
  ];

  static final List<String> colorNames = [
    'Black',
    'Red',
    'Blue',
    'Grey',
    'Purple',
  ];
  static final List<String> sizeLabels = ['S', 'M', 'L', 'XL', 'XXL'];
  static final List<double> prices = [9.0, 10.0, 12.0, 14.0, 16.0];

  static const String productDescription = """
Made for work or for the weekends, this plain t-shirt can be dressed up or down and gives any outfit the clean look you want. Each top is made from premium cotton for a soft, comfortable feel that lasts all day.

Features:
• 100% Premium Cotton
• Crewneck design
• Regular fit
• Double-stitched seams for durability
• Tear-away label for comfort
• Machine washable

Care Instructions:
Wash inside out in cold water with similar colors. Tumble dry low or lay flat to dry. Do not bleach. Iron on low heat if needed.

This versatile tee pairs perfectly with jeans for a casual look or under a blazer for a smart-casual style. Available in multiple colors to match any wardrobe.
""";
}
