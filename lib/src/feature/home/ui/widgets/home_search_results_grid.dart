import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_product_card.dart';

class HomeSearchResultsGrid extends StatelessWidget {
  const HomeSearchResultsGrid({required this.products, required this.onProductTap, super.key});

  final List<Map<String, dynamic>> products;
  final ValueChanged<Map<String, dynamic>> onProductTap;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
        child: Center(
          child: Text(
            context.localized.searchEmptyResults,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.homeTextSecondary,
              fontSize: 15,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 20,
        crossAxisSpacing: 12,
        childAspectRatio: 0.56,
      ),
      itemBuilder: (_, index) {
        final item = products[index];
        return HomeProductCard(product: item, onTap: () => onProductTap(item));
      },
    );
  }
}
