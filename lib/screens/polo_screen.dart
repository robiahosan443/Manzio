import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class PoloScreen extends StatelessWidget {
  const PoloScreen({super.key});

  static const List<Product> _products = [
    Product(title: 'Classic Polo', price: 34.99, available: true, category: 'Polo',
        imageUrl: 'https://images.unsplash.com/photo-1598033129183-c4f50c736f10?w=400'),
    Product(title: 'Slim Fit Polo', price: 37.99, available: true, category: 'Polo',
        imageUrl: 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=400'),
    Product(title: 'Pique Polo', price: 39.99, available: false, category: 'Polo',
        imageUrl: 'https://images.unsplash.com/photo-1571945153237-4929e783af4a?w=400'),
    Product(title: 'Long Sleeve Polo', price: 42.99, available: true, category: 'Polo',
        imageUrl: 'https://images.unsplash.com/photo-1620012253295-c15cc3e65df4?w=400'),
    Product(title: 'Striped Polo', price: 36.99, available: true, category: 'Polo',
        imageUrl: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400'),
    Product(title: 'Performance Polo', price: 44.99, available: true, category: 'Polo',
        imageUrl: 'https://images.unsplash.com/photo-1503341504253-dff4815485f1?w=400'),
    Product(title: 'Linen Polo', price: 46.99, available: false, category: 'Polo',
        imageUrl: 'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=400'),
    Product(title: 'Contrast Collar Polo', price: 38.99, available: true, category: 'Polo',
        imageUrl: 'https://images.unsplash.com/photo-1562157873-818bc0726f68?w=400'),
    Product(title: 'Zip Neck Polo', price: 41.99, available: true, category: 'Polo',
        imageUrl: 'https://images.unsplash.com/photo-1527719327859-c6ce80353573?w=400'),
    Product(title: 'Embroidered Polo', price: 49.99, available: true, category: 'Polo',
        imageUrl: 'https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=400'),
    Product(title: 'Moisture Wicking Polo', price: 43.99, available: false, category: 'Polo',
        imageUrl: 'https://images.unsplash.com/photo-1618354691373-d851c5c3a990?w=400'),
    Product(title: 'Relaxed Polo', price: 35.99, available: true, category: 'Polo',
        imageUrl: 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=400'),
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
