import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class JeansScreen extends StatelessWidget {
  const JeansScreen({super.key});

  static const List<Product> _products = [
    Product(title: 'Slim Fit Jeans', price: 49.99, available: true, category: 'Jeans',
        imageUrl: 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=400'),
    Product(title: 'Straight Cut Jeans', price: 54.99, available: true, category: 'Jeans',
        imageUrl: 'https://images.unsplash.com/photo-1555689502-c4b22d76c56f?w=400'),
    Product(title: 'Skinny Jeans', price: 44.99, available: false, category: 'Jeans',
        imageUrl: 'https://images.unsplash.com/photo-1604176354204-9268737828e4?w=400'),
    Product(title: 'Relaxed Fit Jeans', price: 59.99, available: true, category: 'Jeans',
        imageUrl: 'https://images.unsplash.com/photo-1475178626620-a4d074967452?w=400'),
    Product(title: 'Bootcut Jeans', price: 52.99, available: true, category: 'Jeans',
        imageUrl: 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=400'),
    Product(title: 'Distressed Jeans', price: 57.99, available: true, category: 'Jeans',
        imageUrl: 'https://images.unsplash.com/photo-1598554747436-c9293d6a588f?w=400'),
    Product(title: 'High Waist Jeans', price: 62.99, available: false, category: 'Jeans',
        imageUrl: 'https://images.unsplash.com/photo-1584370848010-d7fe6bc767ec?w=400'),
    Product(title: 'Wide Leg Jeans', price: 64.99, available: true, category: 'Jeans',
        imageUrl: 'https://images.unsplash.com/photo-1560243563-062bfc001d68?w=400'),
    Product(title: 'Tapered Jeans', price: 47.99, available: true, category: 'Jeans',
        imageUrl: 'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=400'),
    Product(title: 'Cropped Jeans', price: 43.99, available: true, category: 'Jeans',
        imageUrl: 'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?w=400'),
    Product(title: 'Dark Wash Jeans', price: 55.99, available: false, category: 'Jeans',
        imageUrl: 'https://images.unsplash.com/photo-1517445312882-bc9910d016b7?w=400'),
    Product(title: 'Light Wash Jeans', price: 48.99, available: true, category: 'Jeans',
        imageUrl: 'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=400'),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 280,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.72,
      ),
      itemCount: _products.length,
      itemBuilder: (context, index) => ProductCard(product: _products[index]),
    );
  }
}
