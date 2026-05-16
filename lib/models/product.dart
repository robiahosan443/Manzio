class Product {
  final String title;
  final double price;
  final bool available;
  final String imageUrl;
  final String category;
  final String description;
  final List<String> sizes;
  final List<String> colors;

  const Product({
    required this.title,
    required this.price,
    required this.available,
    required this.imageUrl,
    required this.category,
    this.description =
        'Premium quality garment crafted with attention to detail. '
        'Made from high-grade fabric for lasting comfort and style. '
        'Perfect for everyday wear or special occasions.',
    this.sizes = const ['XS', 'S', 'M', 'L', 'XL', 'XXL'],
    this.colors = const ['Black', 'White', 'Navy', 'Grey'],
  });
}
