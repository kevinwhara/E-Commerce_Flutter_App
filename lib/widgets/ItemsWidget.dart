import 'package:flutter/material.dart';
import '../data/mock_catalog.dart';
import '../pages/product_detail_page.dart';
import 'product_card.dart';

class ItemsWidget extends StatelessWidget {
  const ItemsWidget({super.key, this.category, this.query = ''});
  final String? category;
  final String query;
  @override
  Widget build(BuildContext context) {
    final visible = products.where((product) {
      final categoryMatch =
          category == null ||
          category == 'Semua' ||
          product.category == category;
      final queryMatch =
          query.isEmpty ||
          product.name.toLowerCase().contains(query.toLowerCase()) ||
          product.category.toLowerCase().contains(query.toLowerCase());
      return categoryMatch && queryMatch;
    }).toList();
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 1100
            ? 5
            : constraints.maxWidth >= 700
            ? 4
            : 2;
        final cardWidth =
            (constraints.maxWidth - ((columns - 1) * 12)) / columns;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: cardWidth * 1.75,
          ),
          itemCount: visible.length,
          itemBuilder: (_, index) => ProductCard(
            product: visible[index],
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProductDetailPage(product: visible[index]),
              ),
            ),
          ),
        );
      },
    );
  }
}
