import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class ShortsScreen extends StatelessWidget {
  const ShortsScreen({super.key});

  static const List<Product> _products = [
    Product(title: 'Chino Shorts', price: 29.99, available: true, category: 'Shorts',
        imageUrl: 'https://images.unsplash.com/photo-1591195853828-11db59a44f43?w=400'),
    Product(title: 'Denim Shorts', price: 34.99, available: true, category: 'Shorts',
        imageUrl: 'https://images.unsplash.com/photo-1565084888279-aca607ecce0c?w=400'),
    Product(title: 'Athletic Shorts', price: 24.99, available: true, category: 'Shorts',
        imageUrl: 'https://images.unsplash.com/photo-1539185441755-769473a23570?w=400'),
    Product(title: 'Cargo Shorts', price: 37.99, available: false, category: 'Shorts',
        imageUrl: 'https://images.unsplash.com/photo-1600717535275-0b18ede2f7fc?w=400'),
    Product(title: 'Swim Shorts', price: 27.99, available: true, category: 'Shorts',
        imageUrl: 'https://images.unsplash.com/photo-1562157873-818bc0726f68?w=400'),
    Product(title: 'Linen Shorts', price: 32.99, available: true, category: 'Shorts',
        imageUrl: 'https://images.unsplash.com/photo-1527719327859-c6ce80353573?w=400'),
    Product(title: 'Board Shorts', price: 31.99, available: false, category: 'Shorts',
        imageUrl: 'https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=400'),
    Product(title: 'Jogger Shorts', price: 26.99, available: true, category: 'Shorts',
        imageUrl: 'https://images.unsplash.com/photo-1618354691373-d851c5c3a990?w=400'),
    Product(title: 'Tailored Shorts', price: 39.99, available: true, category: 'Shorts',
        imageUrl: 'https://images.unsplash.com/photo-1598033129183-c4f50c736f10?w=400'),
    Product(title: 'Printed Shorts', price: 28.99, available: true, category: 'Shorts',
        imageUrl: 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=400'),
    Product(title: 'Stretch Shorts', price: 25.99, available: false, category: 'Shorts',
        imageUrl: 'https://images.unsplash.com/photo-1571945153237-4929e783af4a?w=400'),
    Product(title: 'Pleated Shorts', price: 35.99, available: true, category: 'Shorts',
        imageUrl: 'https://images.unsplash.com/photo-1620012253295-c15cc3e65df4?w=400'),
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
