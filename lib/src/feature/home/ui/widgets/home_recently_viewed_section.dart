import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_product_card.dart';

class HomeRecentlyViewedSection extends StatelessWidget {
  const HomeRecentlyViewedSection({required this.products, required this.onProductTap, super.key});

  final List<Map<String, dynamic>> products;
  final ValueChanged<Map<String, dynamic>> onProductTap;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            context.localized.searchRecentlyViewed,
            style: const TextStyle(
              color: AppColors.homeTextPrimary,
              fontSize: 19,
              fontWeight: FontWeight.w400,
              height: 1.2,
            ),
          ),
        ),
        const Gap(14),
        SizedBox(
          height: HomeProductCard.imageHeight + 70,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: products.length,
            separatorBuilder: (_, _) => const Gap(12),
            itemBuilder: (_, index) {
              final item = products[index];
              return HomeProductCard(product: item, onTap: () => onProductTap(item));
            },
          ),
        ),
      ],
    );
  }
}
