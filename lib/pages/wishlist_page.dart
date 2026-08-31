import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../services/shop_state.dart';
import '../widgets/product_card.dart';
import 'product_detail_page.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: ShopState.instance,
    builder: (context, _) {
      final saved = ShopState.instance.favoriteProducts;
      if (saved.isEmpty) {
        return Scaffold(
          appBar: AppBar(title: const Text('Wishlist')),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.favorite_border_rounded,
                    size: 72,
                    color: AppColors.primary.withValues(alpha: .5),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No saved products yet.',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Mulai simpan produk yang kamu suka.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.muted),
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: () => Navigator.pushNamed(context, '/'),
                    child: const Text('Explore products'),
                  ),
                ],
              ),
            ),
          ),
        );
      }
      return Scaffold(
        appBar: AppBar(title: const Text('Wishlist')),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 1000
                ? 4
                : constraints.maxWidth >= 650
                ? 3
                : 2;
            final cardWidth =
                (constraints.maxWidth - ((columns - 1) * 12)) / columns;
            return GridView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: saved.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: cardWidth * 1.75,
              ),
              itemBuilder: (_, index) => ProductCard(
                product: saved[index],
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailPage(product: saved[index]),
                  ),
                ),
              ),
            );
          },
        ),
      );
    },
  );
}
