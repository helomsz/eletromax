import 'package:flutter/material.dart';

import 'home_header.dart';
import 'home_search_bar.dart';
import 'product_grid.dart';
import 'promo_banner.dart';

class HomeContent extends StatelessWidget {
  final List products;
  final List promotions;
  final Future<void> Function() onRefresh;
  final VoidCallback onCartTap;

  const HomeContent({
    super.key,
    required this.products,
    required this.promotions,
    required this.onRefresh,
    required this.onCartTap,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      color: const Color(0xFF1565C0),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeader(),
              const SizedBox(height: 30),
              const HomeSearchBar(),
              const SizedBox(height: 30),
              if (promotions.isNotEmpty) ...[
                PromoBanner(promotions: promotions),
                const SizedBox(height: 35),
              ],
              const Text(
                'Produtos populares',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 20),
              ProductGrid(
                products: products,
                onCartTap: onCartTap,
                onRefresh: () => onRefresh(),
              ),
              const SizedBox(height: 120),
            ],
          ),
        ),
      ),
    );
  }
}
