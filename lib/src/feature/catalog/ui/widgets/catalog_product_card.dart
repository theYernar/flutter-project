import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class CatalogProductCard extends StatelessWidget {
  const CatalogProductCard({
    required this.product,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteTap,
    this.isSingleColumn = false,
    super.key,
  });

  final Map<String, dynamic> product;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;
  final bool isSingleColumn;

  @override
  Widget build(BuildContext context) {
    final imageUrl = '${product['image_url'] ?? ''}';
    final title = '${product['title'] ?? ''}';
    final price = product['price'] as num?;
    final currency = '${product['currency'] ?? '₸'}';
    final badge = product['badge'] as String?;
    final colors = (product['colors'] as List<dynamic>? ?? const []).whereType<int>().toList();

    return BouncyButton(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: isSingleColumn ? 0.84 : 0.72,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AppMediaImage(
                  imageUrl: imageUrl,
                  borderRadius: BorderRadius.circular(14),
                  alignment: Alignment.topCenter,
                ),
                if (badge != null && badge.isNotEmpty)
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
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
                Positioned(
                  top: 8,
                  right: 8,
                  child: BouncyButton(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      onFavoriteTap();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: isFavorite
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
              ],
            ),
          ),
          const Gap(8),
          Text(
            title.toUpperCase(),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColors.homeTextPrimary,
              fontSize: isSingleColumn ? 13 : 12,
              fontWeight: FontWeight.w400,
              letterSpacing: 0.3,
              height: 1.3,
            ),
          ),
          if (price != null) ...[
            const Gap(4),
            Text(
              '${price.thousandFormat()} $currency',
              style: TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: isSingleColumn ? 15 : 13.5,
                fontWeight: FontWeight.w500,
                height: 1.2,
              ),
            ),
          ],
          if (colors.isNotEmpty) ...[
            const Gap(6),
            Row(
              children: [
                for (var i = 0; i < colors.length; i++) ...[
                  if (i > 0) const Gap(6),
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: Color(colors[i]),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black.withValues(alpha: 0.1), width: 0.5),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}
