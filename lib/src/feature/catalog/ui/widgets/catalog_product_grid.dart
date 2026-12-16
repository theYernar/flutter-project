import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/feature/catalog/ui/widgets/catalog_product_card.dart';

class CatalogProductGrid extends StatelessWidget {
  const CatalogProductGrid({
    required this.products,
    required this.isTwoColumns,
    required this.favoriteIds,
    required this.onProductTap,
    required this.onFavoriteTap,
    super.key,
  });

  final List<Map<String, dynamic>> products;
  final bool isTwoColumns;
  final Set<String> favoriteIds;
  final ValueChanged<Map<String, dynamic>> onProductTap;
  final ValueChanged<String> onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) return const SizedBox.shrink();

    if (!isTwoColumns) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            for (var i = 0; i < products.length; i++) ...[
              if (i > 0) const Gap(24),
              CatalogProductCard(
                product: products[i],
                isSingleColumn: true,
                isFavorite: favoriteIds.contains('${products[i]['id'] ?? ''}'),
                onTap: () => onProductTap(products[i]),
                onFavoriteTap: () => onFavoriteTap('${products[i]['id'] ?? ''}'),
              ),
            ],
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          for (var i = 0; i < products.length; i += 2) ...[
            if (i > 0) const Gap(20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: CatalogProductCard(
                    product: products[i],
                    isFavorite: favoriteIds.contains('${products[i]['id'] ?? ''}'),
                    onTap: () => onProductTap(products[i]),
                    onFavoriteTap: () => onFavoriteTap('${products[i]['id'] ?? ''}'),
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: i + 1 < products.length
                      ? CatalogProductCard(
                          product: products[i + 1],
                          isFavorite: favoriteIds.contains('${products[i + 1]['id'] ?? ''}'),
                          onTap: () => onProductTap(products[i + 1]),
                          onFavoriteTap: () => onFavoriteTap('${products[i + 1]['id'] ?? ''}'),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
