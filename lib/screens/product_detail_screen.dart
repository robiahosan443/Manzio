import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String? _selectedSize;
  String? _selectedColor;
  int _quantity = 1;

  static const Color _gold = Color(0xFFD4AF37);

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final bool isWide = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: _buildAppBar(context),
      body: isWide
          ? _buildWideLayout(context, p)
          : _buildNarrowLayout(context, p),
    );
  }

  // ── AppBar ────────────────────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(64),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.black,
          border: Border(
            bottom: BorderSide(color: Color(0xFF2A2A2A), width: 1),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new,
                      color: Colors.white, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(width: 8),
                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: 'MAN',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 4,
                        ),
                      ),
                      TextSpan(
                        text: 'ZIO',
                        style: TextStyle(
                          color: _gold,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 4,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.favorite_border,
                      color: Colors.white, size: 22),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.shopping_bag_outlined,
                      color: Colors.white, size: 22),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Wide layout (tablet / web) ────────────────────────────────────────────
  Widget _buildWideLayout(BuildContext context, Product p) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left — image
        Expanded(
          flex: 5,
          child: _ProductImage(imageUrl: p.imageUrl),
        ),
        // Right — details
        Expanded(
          flex: 5,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(40),
            child: _ProductInfo(
              product: p,
              selectedSize: _selectedSize,
              selectedColor: _selectedColor,
              quantity: _quantity,
              onSizeSelected: (s) => setState(() => _selectedSize = s),
              onColorSelected: (c) => setState(() => _selectedColor = c),
              onQuantityChanged: (q) => setState(() => _quantity = q),
            ),
          ),
        ),
      ],
    );
  }

  // ── Narrow layout (mobile) ────────────────────────────────────────────────
  Widget _buildNarrowLayout(BuildContext context, Product p) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 380,
            child: _ProductImage(imageUrl: p.imageUrl),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: _ProductInfo(
              product: p,
              selectedSize: _selectedSize,
              selectedColor: _selectedColor,
              quantity: _quantity,
              onSizeSelected: (s) => setState(() => _selectedSize = s),
              onColorSelected: (c) => setState(() => _selectedColor = c),
              onQuantityChanged: (q) => setState(() => _quantity = q),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Product image panel ───────────────────────────────────────────────────────
class _ProductImage extends StatelessWidget {
  final String imageUrl;
  const _ProductImage({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEEEEEE),
      child: Image.network(
        imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (_, __, ___) => const Center(
          child: Icon(Icons.image_not_supported, size: 80, color: Colors.grey),
        ),
        loadingBuilder: (_, child, progress) {
          if (progress == null) return child;
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}

// ── Product info panel ────────────────────────────────────────────────────────
class _ProductInfo extends StatelessWidget {
  final Product product;
  final String? selectedSize;
  final String? selectedColor;
  final int quantity;
  final ValueChanged<String> onSizeSelected;
  final ValueChanged<String> onColorSelected;
  final ValueChanged<int> onQuantityChanged;

  static const Color _gold = Color(0xFFD4AF37);

  const _ProductInfo({
    required this.product,
    required this.selectedSize,
    required this.selectedColor,
    required this.quantity,
    required this.onSizeSelected,
    required this.onColorSelected,
    required this.onQuantityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Category tag
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          color: Colors.black,
          child: Text(
            product.category.toUpperCase(),
            style: const TextStyle(
              color: _gold,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
        ),
        const SizedBox(height: 14),

        // Title
        Text(
          product.title,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: Colors.black,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 10),

        // Price + availability row
        Row(
          children: [
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(width: 16),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: product.available
                    ? Colors.green.shade50
                    : Colors.red.shade50,
                border: Border.all(
                  color: product.available
                      ? Colors.green.shade300
                      : Colors.red.shade300,
                ),
              ),
              child: Text(
                product.available ? 'In Stock' : 'Out of Stock',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: product.available
                      ? Colors.green.shade700
                      : Colors.red.shade700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Divider
        const Divider(color: Color(0xFFE0E0E0)),
        const SizedBox(height: 16),

        // Description
        const Text(
          'DESCRIPTION',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          product.description,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black87,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 24),

        // Color selector
        const Text(
          'COLOR',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          children: product.colors.map((color) {
            final bool isSelected = selectedColor == color;
            return GestureDetector(
              onTap: () => onColorSelected(color),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.black : Colors.white,
                  border: Border.all(
                    color: isSelected ? Colors.black : const Color(0xFFCCCCCC),
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Text(
                  color,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected
                        ? FontWeight.w700
                        : FontWeight.normal,
                    color: isSelected ? Colors.white : Colors.black87,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 24),

        // Size selector
        const Text(
          'SIZE',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: product.sizes.map((size) {
            final bool isSelected = selectedSize == size;
            return GestureDetector(
              onTap: () => onSizeSelected(size),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 52,
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? Colors.black : Colors.white,
                  border: Border.all(
                    color: isSelected ? Colors.black : const Color(0xFFCCCCCC),
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Text(
                  size,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected
                        ? FontWeight.w700
                        : FontWeight.normal,
                    color: isSelected ? Colors.white : Colors.black87,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 24),

        // Quantity selector
        const Text(
          'QUANTITY',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _QtyButton(
              icon: Icons.remove,
              onTap: () {
                if (quantity > 1) onQuantityChanged(quantity - 1);
              },
            ),
            Container(
              width: 52,
              height: 44,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                border: Border.symmetric(
                  horizontal: BorderSide(color: Color(0xFFCCCCCC)),
                ),
              ),
              child: Text(
                '$quantity',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            _QtyButton(
              icon: Icons.add,
              onTap: () => onQuantityChanged(quantity + 1),
            ),
          ],
        ),
        const SizedBox(height: 32),

        // Add to cart button
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: product.available ? () {} : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              disabledBackgroundColor: Colors.grey.shade300,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.zero,
              ),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.shopping_bag_outlined, size: 20),
                const SizedBox(width: 10),
                Text(
                  product.available
                      ? 'ADD TO CART'
                      : 'OUT OF STOCK',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Wishlist button
        SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black,
              side: const BorderSide(color: Colors.black, width: 1.5),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.zero,
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite_border, size: 20),
                SizedBox(width: 10),
                Text(
                  'ADD TO WISHLIST',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 32),

        // Shipping info
        const Divider(color: Color(0xFFE0E0E0)),
        const SizedBox(height: 16),
        _InfoRow(icon: Icons.local_shipping_outlined,
            text: 'Free shipping on orders over \$75'),
        const SizedBox(height: 10),
        _InfoRow(icon: Icons.replay_outlined,
            text: 'Free returns within 30 days'),
        const SizedBox(height: 10),
        _InfoRow(icon: Icons.verified_outlined,
            text: '100% authentic product guarantee'),
        const SizedBox(height: 32),
      ],
    );
  }
}

// ── Small helpers ─────────────────────────────────────────────────────────────
class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _QtyButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFCCCCCC)),
        ),
        child: Icon(icon, size: 18),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.black54),
        const SizedBox(width: 10),
        Text(
          text,
          style: const TextStyle(fontSize: 13, color: Colors.black54),
        ),
      ],
    );
  }
}
