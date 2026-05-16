import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class TshirtScreen extends StatelessWidget {
  const TshirtScreen({super.key});

  static const List<Product> _products = [
    Product(title: 'Plain White Tee', price: 19.99, available: true, category: 'T-Shirt',
        imageUrl: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400'),
    Product(title: 'Graphic Print Tee', price: 24.99, available: true, category: 'T-Shirt',
        imageUrl: 'https://images.unsplash.com/photo-1503341504253-dff4815485f1?w=400'),
    Product(title: 'Oversized Tee', price: 27.99, available: true, category: 'T-Shirt',
        imageUrl: 'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=400'),
    Product(title: 'Striped Tee', price: 22.99, available: false, category: 'T-Shirt',
        imageUrl: 'https://images.unsplash.com/photo-1562157873-818bc0726f68?w=400'),
    Product(title: 'V-Neck Tee', price: 21.99, available: true, category: 'T-Shirt',
        imageUrl: 'https://images.unsplash.com/photo-1527719327859-c6ce80353573?w=400'),
    Product(title: 'Pocket Tee', price: 23.99, available: true, category: 'T-Shirt',
        imageUrl: 'https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=400'),
    Product(title: 'Longline Tee', price: 26.99, available: false, category: 'T-Shirt',
        imageUrl: 'https://images.unsplash.com/photo-1618354691373-d851c5c3a990?w=400'),
    Product(title: 'Henley Tee', price: 28.99, available: true, category: 'T-Shirt',
        imageUrl: 'https://images.unsplash.com/photo-1598033129183-c4f50c736f10?w=400'),
    Product(title: 'Tie-Dye Tee', price: 29.99, available: true, category: 'T-Shirt',
        imageUrl: 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=400'),
    Product(title: 'Crew Neck Tee', price: 20.99, available: true, category: 'T-Shirt',
        imageUrl: 'https://images.unsplash.com/photo-1571945153237-4929e783af4a?w=400'),
    Product(title: 'Muscle Fit Tee', price: 25.99, available: false, category: 'T-Shirt',
        imageUrl: 'https://images.unsplash.com/photo-1620012253295-c15cc3e65df4?w=400'),
    Product(title: 'Raglan Tee', price: 24.49, available: true, category: 'T-Shirt',
        imageUrl: 'https://images.unsplash.com/photo-1591195853828-11db59a44f43?w=400'),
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
