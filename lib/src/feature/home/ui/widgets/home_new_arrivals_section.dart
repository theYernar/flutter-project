import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_product_card.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_section_header.dart';

class HomeNewArrivalsSection extends StatelessWidget {
  const HomeNewArrivalsSection({
    required this.products,
    required this.onViewAllTap,
    required this.onProductTap,
    super.key,
  });

  final List<Map<String, dynamic>> products;
  final VoidCallback onViewAllTap;
  final ValueChanged<Map<String, dynamic>> onProductTap;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) return const SizedBox.shrink();

    final l10n = context.localized;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeader(
          title: l10n.homeNewArrivals,
          actionLabel: l10n.homeViewAll,
          onActionTap: onViewAllTap,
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
