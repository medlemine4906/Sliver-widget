import 'package:flutter/material.dart';
import '../widgets/section_header.dart';
import '../widgets/category_item.dart';
import '../widgets/featured_card.dart';
import '../widgets/product_card.dart';
import 'product_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<Map<String, dynamic>> _categories = [
    {'label': 'Tous',      'icon': Icons.apps,              'color': Color(0xFF6C63FF)},
    {'label': 'Vêtements', 'icon': Icons.checkroom,         'color': Color(0xFFFF6584)},
    {'label': 'Électro',   'icon': Icons.devices,           'color': Color(0xFF43C6AC)},
    {'label': 'Sport',     'icon': Icons.sports_basketball, 'color': Color(0xFFFF9F43)},
    {'label': 'Maison',    'icon': Icons.home_outlined,     'color': Color(0xFF5F27CD)},
    {'label': 'Beauté',    'icon': Icons.spa_outlined,      'color': Color(0xFFEE5A24)},
  ];

  static const List<Map<String, dynamic>> _featured = [
    {'name': 'Air Max Pro', 'brand': 'Nike',  'price': '12 500 MRU', 'oldPrice': '15 000 MRU', 'color': Color(0xFF6C63FF), 'icon': Icons.directions_run, 'tag': 'Nouveau'},
    {'name': 'iPhone 15',   'brand': 'Apple', 'price': '89 000 MRU', 'oldPrice': '95 000 MRU', 'color': Color(0xFF43C6AC), 'icon': Icons.phone_iphone,   'tag': '-6%'},
    {'name': 'Casque Pro',  'brand': 'Sony',  'price': '8 900 MRU',  'oldPrice': '11 000 MRU', 'color': Color(0xFFFF6584), 'icon': Icons.headphones,     'tag': '-19%'},
  ];

  static const List<Map<String, dynamic>> _products = [
    {'name': 'Veste en cuir', 'price': '7 200 MRU',  'color': Color(0xFF6C63FF), 'icon': Icons.checkroom,         'rating': '4.8'},
    {'name': 'Montre Smart',  'price': '15 000 MRU', 'color': Color(0xFF43C6AC), 'icon': Icons.watch,             'rating': '4.6'},
    {'name': 'Sac à dos',     'price': '3 500 MRU',  'color': Color(0xFFFF9F43), 'icon': Icons.backpack,          'rating': '4.9'},
    {'name': 'Lunettes UV',   'price': '2 100 MRU',  'color': Color(0xFFFF6584), 'icon': Icons.wb_sunny_outlined, 'rating': '4.5'},
    {'name': 'Laptop Ultra',  'price': '55 000 MRU', 'color': Color(0xFF5F27CD), 'icon': Icons.laptop,            'rating': '4.7'},
    {'name': 'Sneakers X',    'price': '9 800 MRU',  'color': Color(0xFFEE5A24), 'icon': Icons.directions_run,   'rating': '4.4'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [

          // ── 1. SliverAppBar ──────────────────────────────
          SliverAppBar(
            pinned: true,
            floating: true,
            snap: true,
            expandedHeight: 180,
            backgroundColor: const Color(0xFF6C63FF),
            // ✅ Panier — 1 seule fois ici
            actions: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              // ✅ Titre — 1 seule fois ici, animé automatiquement par Flutter
              title: const Text(
                'ShopSliver',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              titlePadding: const EdgeInsets.only(left: 20, bottom: 12),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF6C63FF), Color(0xFF3F3D56)],
                  ),
                ),
                // ✅ Seulement ce qui est UNIQUE à l'état étendu
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 50),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        // Sous-titre unique à l'état étendu
                        const Text(
                          'Bonjour 👋',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        const SizedBox(height: 16),
                        // Barre de recherche unique à l'état étendu
                        Container(
                          height: 42,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Row(
                            children: [
                              SizedBox(width: 12),
                              Icon(Icons.search, color: Colors.white70, size: 20),
                              SizedBox(width: 8),
                              Text(
                                'Rechercher un produit...',
                                style: TextStyle(color: Colors.white60, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── 2. Catégories ────────────────────────────────
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 20, 20, 12),
                  child: Text(
                    'Catégories',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(
                  height: 90,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _categories.length,
                    itemBuilder: (context, index) => CategoryItem(
                      label: _categories[index]['label'] as String,
                      icon: _categories[index]['icon'] as IconData,
                      color: _categories[index]['color'] as Color,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── 3. Header collant Vedettes ───────────────────
          SliverPersistentHeader(
            pinned: true,
            delegate: SectionHeader(title: '🔥 Produits vedettes'),
          ),

          // ── 4. SliverList Vedettes ───────────────────────
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => FeaturedCard(
                product: _featured[index],
                onTap: () => Navigator.push(  
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductScreen(product: _featured[index]),
                  ),
                ),
              ),
              childCount: _featured.length,
            ),
          ),

          // ── 5. Header collant Produits ───────────────────
          SliverPersistentHeader(
            pinned: true,
            delegate: SectionHeader(title: '🛍️ Tous les produits'),
          ),

          // ── 6. SliverGrid ────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.85,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => ProductCard(
                  product: _products[index],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductScreen(product: _products[index]),
                    ),
                  ),
                ),
                childCount: _products.length,
              ),
            ),
          ),

          // ── 7. Footer ────────────────────────────────────
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Center(
                child: Text(
                  'ShopSliver © 2026',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}