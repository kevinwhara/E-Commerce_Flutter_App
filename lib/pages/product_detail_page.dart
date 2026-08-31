import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/currency.dart';
import '../models/product.dart';
import '../services/shop_state.dart';
import '../widgets/app_image.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, required this.product});
  final Product product;
  @override
  Widget build(BuildContext context) {
    final state = ShopState.instance;
    return Scaffold(
      appBar: AppBar(title: const Text('Detail produk')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.xl),
            child: AspectRatio(
              aspectRatio: 1.2,
              child: AppNetworkImage(url: product.imageUrl),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: Text(
                  product.name,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              AnimatedBuilder(
                animation: state,
                builder: (_, __) => IconButton(
                  onPressed: () => state.toggleFavorite(product),
                  icon: Icon(
                    state.isFavorite(product)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: AppColors.error,
                  ),
                ),
              ),
            ],
          ),
          Text(
            product.category,
            style: const TextStyle(color: AppColors.secondary),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              const Icon(Icons.star_rounded, color: AppColors.accent),
              Text(' ${product.rating}  ·  ${product.reviewCount} ulasan'),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            rupiah(product.price),
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Deskripsi',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            product.description,
            style: const TextStyle(color: AppColors.muted, height: 1.5),
          ),
          const SizedBox(height: AppSpacing.xl),
          FilledButton.icon(
            onPressed: () {
              state.addToCart(product);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Produk ditambahkan ke cart')),
              );
            },
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text('Tambah ke cart'),
          ),
          const SizedBox(height: AppSpacing.sm),
          OutlinedButton(
            onPressed: () {
              state.addToCart(product);
              Navigator.pushNamed(context, '/cart');
            },
            child: const Text('Beli sekarang'),
          ),
        ],
      ),
    );
  }
}
