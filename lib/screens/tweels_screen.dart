import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class TweelsScreen extends StatelessWidget {
  const TweelsScreen({super.key});

  static const List<Product> _products = [
    Product(title: 'Classic Tweel', price: 39.99, available: true, category: 'Tweels',
        imageUrl: 'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=400'),
    Product(title: 'Slim Tweel', price: 44.99, available: true, category: 'Tweels',
        imageUrl: 'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?w=400'),
    Product(title: 'Cargo Tweel', price: 49.99, available: false, category: 'Tweels',
        imageUrl: 'https://images.unsplash.com/photo-1517445312882-bc9910d016b7?w=400'),
    Product(title: 'Chino Tweel', price: 42.99, available: true, category: 'Tweels',
        imageUrl: 'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=400'),
    Product(title: 'Stretch Tweel', price: 46.99, available: true, category: 'Tweels',
        imageUrl: 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=400'),
    Product(title: 'Pleated Tweel', price: 51.99, available: true, category: 'Tweels',
        imageUrl: 'https://images.unsplash.com/photo-1555689502-c4b22d76c56f?w=400'),
    Product(title: 'Flat Front Tweel', price: 43.99, available: false, category: 'Tweels',
        imageUrl: 'https://images.unsplash.com/photo-1604176354204-9268737828e4?w=400'),
    Product(title: 'Tapered Tweel', price: 47.99, available: true, category: 'Tweels',
        imageUrl: 'https://images.unsplash.com/photo-1475178626620-a4d074967452?w=400'),
    Product(title: 'Linen Tweel', price: 53.99, available: true, category: 'Tweels',
        imageUrl: 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=400'),
    Product(title: 'Cotton Tweel', price: 40.99, available: true, category: 'Tweels',
        imageUrl: 'https://images.unsplash.com/photo-1598554747436-c9293d6a588f?w=400'),
    Product(title: 'Wool Blend Tweel', price: 64.99, available: false, category: 'Tweels',
        imageUrl: 'https://images.unsplash.com/photo-1584370848010-d7fe6bc767ec?w=400'),
    Product(title: 'Relaxed Tweel', price: 45.99, available: true, category: 'Tweels',
        imageUrl: 'https://images.unsplash.com/photo-1560243563-062bfc001d68?w=400'),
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
