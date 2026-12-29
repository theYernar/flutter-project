import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/favorite/ui/widgets/favorite_item_card.dart';

class FavoriteItemsGrid extends StatelessWidget {
  const FavoriteItemsGrid({
    required this.items,
    required this.priceDropCount,
    required this.isSelectionMode,
    required this.selectedIds,
    required this.onItemTap,
    required this.onHeartTap,
    required this.onAddToCartTap,
    this.unfavoritedIds = const {},
    super.key,
  });

  final List<Map<String, dynamic>> items;
  final int priceDropCount;
  final bool isSelectionMode;
  final Set<String> selectedIds;
  final Set<String> unfavoritedIds;
  final ValueChanged<Map<String, dynamic>> onItemTap;
  final ValueChanged<String> onHeartTap;
  final ValueChanged<Map<String, dynamic>> onAddToCartTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (priceDropCount > 0) ...[
            Text(
              context.localized.favoritePriceDropNotice(priceDropCount),
              style: const TextStyle(
                color: AppColors.homeActionLink,
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
            ),
            const Gap(14),
          ],
          for (var i = 0; i < items.length; i += 2) ...[
            if (i > 0) const Gap(20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: FavoriteItemCard(
                    item: items[i],
                    isSelectionMode: isSelectionMode,
                    isSelected: selectedIds.contains('${items[i]['id'] ?? ''}'),
                    isFavorite: !unfavoritedIds.contains('${items[i]['id'] ?? ''}'),
                    onTap: () => onItemTap(items[i]),
                    onHeartTap: () => onHeartTap('${items[i]['id'] ?? ''}'),
                    onAddToCartTap: () => onAddToCartTap(items[i]),
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: i + 1 < items.length
                      ? FavoriteItemCard(
                          item: items[i + 1],
                          isSelectionMode: isSelectionMode,
                          isSelected: selectedIds.contains('${items[i + 1]['id'] ?? ''}'),
                          isFavorite: !unfavoritedIds.contains('${items[i + 1]['id'] ?? ''}'),
                          onTap: () => onItemTap(items[i + 1]),
                          onHeartTap: () => onHeartTap('${items[i + 1]['id'] ?? ''}'),
                          onAddToCartTap: () => onAddToCartTap(items[i + 1]),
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
