import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class FavoriteLookCard extends StatelessWidget {
  const FavoriteLookCard({
    required this.look,
    required this.isSelectionMode,
    required this.isSelected,
    required this.onHeartTap,
    required this.onBuyLookTap,
    this.isFavorite = true,
    super.key,
  });

  final Map<String, dynamic> look;
  final bool isSelectionMode;
  final bool isSelected;
  final bool isFavorite;
  final VoidCallback onHeartTap;
  final VoidCallback onBuyLookTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final imageUrl = '${look['image_url'] ?? ''}';
    final title = '${look['title'] ?? ''}';
    final subtitle = '${look['subtitle'] ?? ''}';
    final price = look['price'] as num? ?? 0;
    final currency = '${look['currency'] ?? '₸'}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 1.04,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppMediaImage(
                imageUrl: imageUrl,
                borderRadius: BorderRadius.circular(16),
                alignment: Alignment.topCenter,
              ),
              Positioned(
                top: 12,
                right: 12,
                child: BouncyButton(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onHeartTap();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: isSelectionMode
                        ? Container(
                            width: 24,
                            height: 24,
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
                                ? const Icon(Icons.check_rounded, color: Colors.white, size: 15)
                                : null,
                          )
                        : isFavorite
                        ? const Icon(Icons.favorite_rounded, color: AppColors.saleAccent, size: 22)
                        : Assets.icons.favorite.svg(
                            width: 22,
                            height: 22,
                            colorFilter: const ColorFilter.mode(
                              AppColors.homeTextPrimary,
                              BlendMode.srcIn,
                            ),
                          ),
                  ),
                ),
              ),
              Positioned(
                left: 12,
                bottom: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.58),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.auto_awesome_outlined, color: Colors.white, size: 14),
                      const Gap(6),
                      Text(
                        l10n.favoriteAiLookBadge,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const Gap(12),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.homeTextPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      height: 1.25,
                    ),
                  ),
                  if (subtitle.isNotEmpty || price > 0) ...[
                    const Gap(2),
                    Text(
                      price > 0
                          ? (subtitle.isNotEmpty
                                ? '$subtitle · ${price.thousandFormat()} $currency'
                                : '${price.thousandFormat()} $currency')
                          : subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.homeTextSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const Gap(12),
            BouncyButton(
              onTap: () {
                HapticFeedback.mediumImpact();
                onBuyLookTap();
              },
              child: Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 22),
                decoration: BoxDecoration(
                  color: AppColors.black,
                  borderRadius: BorderRadius.circular(100),
                ),
                alignment: Alignment.center,
                child: Text(
                  l10n.favoriteBuyLook,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
