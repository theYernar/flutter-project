import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({
    required this.item,
    required this.onProductTap,
    required this.onRemoveTap,
    required this.onSizeTap,
    required this.onIncrementTap,
    required this.onDecrementTap,
    super.key,
  });

  final Map<String, dynamic> item;
  final VoidCallback onProductTap;
  final VoidCallback onRemoveTap;
  final VoidCallback onSizeTap;
  final VoidCallback onIncrementTap;
  final VoidCallback onDecrementTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final imageUrl = '${item['image_url'] ?? ''}';
    final title = '${item['title'] ?? ''}';
    final colorName = '${item['color_name'] ?? ''}';
    final size = '${item['size'] ?? ''}';
    final quantity = (item['quantity'] as int?) ?? 1;
    final maxQuantity = item['max_quantity'] as int?;
    final effectiveMax = maxQuantity != null && maxQuantity < 20 ? maxQuantity : 20;
    final canIncrement = quantity < effectiveMax;
    final isAvailable = item['available'] != false;
    final price = (item['price'] as num?) ?? 0;
    final currency = '${item['currency'] ?? '₸'}';
    final lineTotal = price * quantity;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BouncyButton(
            onTap: onProductTap,
            child: AppMediaImage(
              imageUrl: imageUrl,
              width: 78,
              height: 102,
              borderRadius: BorderRadius.circular(14),
              alignment: Alignment.topCenter,
            ),
          ),
          const Gap(14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: BouncyButton(
                        onTap: onProductTap,
                        child: Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.homeTextPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            height: 1.25,
                          ),
                        ),
                      ),
                    ),
                    const Gap(8),
                    BouncyButton(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        onRemoveTap();
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(2),
                        child: Icon(Icons.close_rounded, color: AppColors.homeActionLink, size: 19),
                      ),
                    ),
                  ],
                ),
                const Gap(6),
                BouncyButton(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onSizeTap();
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        colorName.isNotEmpty ? '$colorName · $size' : size,
                        style: const TextStyle(
                          color: AppColors.homeTextSecondary,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const Gap(2),
                      const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppColors.homeTextSecondary,
                        size: 18,
                      ),
                    ],
                  ),
                ),
                const Gap(12),
                Row(
                  children: [
                    Container(
                      height: 36,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: AppColors.homeBg,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: AppColors.homeSearchChipBorder),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          BouncyButton(
                            onTap: () {
                              HapticFeedback.selectionClick();
                              onDecrementTap();
                            },
                            child: const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                              child: Icon(
                                Icons.remove_rounded,
                                color: AppColors.homeTextPrimary,
                                size: 16,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              '$quantity',
                              style: const TextStyle(
                                color: AppColors.homeTextPrimary,
                                fontSize: 14.5,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          IgnorePointer(
                            ignoring: !canIncrement,
                            child: BouncyButton(
                              onTap: () {
                                HapticFeedback.selectionClick();
                                onIncrementTap();
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                                child: Icon(
                                  Icons.add_rounded,
                                  color: canIncrement
                                      ? AppColors.homeTextPrimary
                                      : AppColors.homeTextSecondary.withValues(alpha: 0.35),
                                  size: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${lineTotal.thousandFormat()} $currency',
                      style: const TextStyle(
                        color: AppColors.homeTextPrimary,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                if (!isAvailable) ...[
                  const Gap(8),
                  Text(
                    maxQuantity != null && maxQuantity > 0 && quantity > maxQuantity
                        ? l10n.cartItemMaxQuantityExceeded(maxQuantity)
                        : l10n.cartItemUnavailable,
                    style: AppTextStyles.fs12w400.copyWith(color: AppColors.saleAccent),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
