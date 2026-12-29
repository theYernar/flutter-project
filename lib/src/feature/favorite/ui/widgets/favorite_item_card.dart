import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class FavoriteItemCard extends StatelessWidget {
  const FavoriteItemCard({
    required this.item,
    required this.isSelectionMode,
    required this.isSelected,
    required this.onTap,
    required this.onHeartTap,
    required this.onAddToCartTap,
    this.isFavorite = true,
    super.key,
  });

  final Map<String, dynamic> item;
  final bool isSelectionMode;
  final bool isSelected;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onHeartTap;
  final VoidCallback onAddToCartTap;

  @override
  Widget build(BuildContext context) {
    final imageUrl = '${item['image_url'] ?? ''}';
    final title = '${item['title'] ?? ''}';
    final price = item['price'] as num? ?? 0;
    final salePrice = item['sale_price'] as num?;
    final currency = '${item['currency'] ?? '₸'}';
    final badge = item['badge'] as String?;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BouncyButton(
          onTap: onTap,
          child: AspectRatio(
            aspectRatio: 0.72,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AppMediaImage(
                  imageUrl: imageUrl,
                  borderRadius: BorderRadius.circular(14),
                  alignment: Alignment.topCenter,
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: BouncyButton(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      onHeartTap();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: isSelectionMode
                          ? Container(
                              width: 22,
                              height: 22,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.black
                                    : Colors.white.withValues(alpha: 0.9),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isSelected ? AppColors.black : AppColors.homeTextSecondary,
                                  width: 1.5,
                                ),
                              ),
                              child: isSelected
                                  ? const Icon(Icons.check_rounded, color: Colors.white, size: 14)
                                  : null,
                            )
                          : isFavorite
                          ? const Icon(
                              Icons.favorite_rounded,
                              color: AppColors.saleAccent,
                              size: 20,
                            )
                          : Assets.icons.favorite.svg(
                              width: 20,
                              height: 20,
                              colorFilter: const ColorFilter.mode(
                                AppColors.homeTextPrimary,
                                BlendMode.srcIn,
                              ),
                            ),
                    ),
                  ),
                ),
                if (badge != null && badge.isNotEmpty)
                  Positioned(
                    left: 10,
                    bottom: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.94),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        badge,
                        style: const TextStyle(
                          color: AppColors.homeTextPrimary,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w400,
                          height: 1.1,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const Gap(8),
        BouncyButton(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title.toUpperCase(),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.homeTextPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.3,
                  height: 1.3,
                ),
              ),
              const Gap(4),
              if (salePrice != null)
                Wrap(
                  spacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      '${salePrice.thousandFormat()} $currency',
                      style: const TextStyle(
                        color: AppColors.saleAccent,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '${price.thousandFormat()} $currency',
                      style: const TextStyle(
                        color: AppColors.homeTextSecondary,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w400,
                        decoration: TextDecoration.lineThrough,
                        decorationColor: AppColors.homeTextSecondary,
                      ),
                    ),
                  ],
                )
              else
                Text(
                  '${price.thousandFormat()} $currency',
                  style: const TextStyle(
                    color: AppColors.homeTextPrimary,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ),
        const Gap(10),
        BouncyButton(
          onTap: () {
            HapticFeedback.selectionClick();
            onAddToCartTap();
          },
          child: Container(
            width: double.infinity,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.homeBg,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: AppColors.black),
            ),
            alignment: Alignment.center,
            child: Text(
              context.localized.productInCartShort,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 13.5,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
