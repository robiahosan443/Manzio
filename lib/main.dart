import 'package:flutter/material.dart';
import 'screens/jeans_screen.dart';
import 'screens/tweels_screen.dart';
import 'screens/tshirt_screen.dart';
import 'screens/polo_screen.dart';
import 'screens/shorts_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Manzio',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        useMaterial3: true,
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    JeansScreen(),
    TweelsScreen(),
    TshirtScreen(),
    PoloScreen(),
    ShortsScreen(),
  ];

  final List<Map<String, dynamic>> _navItems = const [
    {'label': 'Jeans',   'icon': Icons.straighten},
    {'label': 'Tweels',  'icon': Icons.style},
    {'label': 'T-Shirt', 'icon': Icons.checkroom},
    {'label': 'Polo',    'icon': Icons.dry_cleaning},
    {'label': 'Shorts',  'icon': Icons.beach_access},
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isLargeScreen = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      appBar: PreferredSize(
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
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  // ── Hamburger (small screens) ──
                  if (!isLargeScreen)
                    Builder(
                      builder: (ctx) => IconButton(
                        icon: const Icon(Icons.menu, color: Colors.white),
                        onPressed: () => Scaffold.of(ctx).openDrawer(),
                      ),
                    ),

                  // ── Brand logo / name ──
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'MAN',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 4,
                          ),
                        ),
                        TextSpan(
                          text: 'ZIO',
                          style: TextStyle(
                            color: Color(0xFFD4AF37), // gold
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 4,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ── Centered nav (large screens) ──
                  if (isLargeScreen) ...[
                    const Spacer(),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: _navItems.asMap().entries.map((e) {
                        final bool isSelected = _selectedIndex == e.key;
                        return _NavItem(
                          label: e.value['label'],
                          isSelected: isSelected,
                          onTap: () => _onItemTapped(e.key),
                        );
                      }).toList(),
                    ),
                    const Spacer(),
                  ],

                  // ── Right side icons ──
                  IconButton(
                    icon: const Icon(Icons.search,
                        color: Colors.white, size: 22),
                    onPressed: () {},
                    tooltip: 'Search',
                  ),
                  IconButton(
                    icon: const Icon(Icons.favorite_border,
                        color: Colors.white, size: 22),
                    onPressed: () {},
                    tooltip: 'Wishlist',
                  ),
                  IconButton(
                    icon: const Icon(Icons.shopping_bag_outlined,
                        color: Colors.white, size: 22),
                    onPressed: () {},
                    tooltip: 'Cart',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      drawer: Drawer(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Drawer header styled to match brand
            Container(
              height: 120,
              color: Colors.black,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: 'MAN',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 4,
                      ),
                    ),
                    TextSpan(
                      text: 'ZIO',
                      style: TextStyle(
                        color: Color(0xFFD4AF37),
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1, color: Color(0xFFE0E0E0)),
            const SizedBox(height: 8),
            ..._navItems.asMap().entries.map(
              (e) => ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
                leading: Icon(
                  e.value['icon'],
                  color: _selectedIndex == e.key
                      ? const Color(0xFFD4AF37)
                      : Colors.black87,
                ),
                title: Text(
                  e.value['label'],
                  style: TextStyle(
                    fontWeight: _selectedIndex == e.key
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: _selectedIndex == e.key
                        ? const Color(0xFFD4AF37)
                        : Colors.black87,
                    letterSpacing: 1,
                  ),
                ),
                selected: _selectedIndex == e.key,
                selectedTileColor: Colors.black.withOpacity(0.05),
                onTap: () {
                  _onItemTapped(e.key);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
      body: _pages[_selectedIndex],
    );
  }
}

// ── Reusable nav item widget ──────────────────────────────────────────────────
class _NavItem extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final bool active = widget.isSelected || _hovered;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: active
                    ? const Color(0xFFD4AF37)
                    : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label.toUpperCase(),
                style: TextStyle(
                  color: active ? const Color(0xFFD4AF37) : Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.keyboard_arrow_down,
                size: 16,
                color: active ? const Color(0xFFD4AF37) : Colors.white70,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
