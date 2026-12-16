import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class ProductAddedToCartSheet extends StatelessWidget {
  const ProductAddedToCartSheet({
    required this.title,
    required this.colorName,
    required this.size,
    required this.price,
    required this.currency,
    required this.imageUrl,
    required this.cartCount,
    required this.wearWith,
    required this.onGoToCart,
    required this.onRecommendationTap,
    super.key,
  });

  final String title;
  final String colorName;
  final String size;
  final num price;
  final String currency;
  final String imageUrl;
  final int cartCount;
  final List<Map<String, dynamic>> wearWith;
  final VoidCallback onGoToCart;
  final ValueChanged<Map<String, dynamic>> onRecommendationTap;

  static Future<void> show(
    BuildContext context, {
    required String title,
    required String colorName,
    required String size,
    required num price,
    required String currency,
    required String imageUrl,
    required int cartCount,
    required List<Map<String, dynamic>> wearWith,
    required VoidCallback onGoToCart,
    required ValueChanged<Map<String, dynamic>> onRecommendationTap,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.homeBg,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ProductAddedToCartSheet(
        title: title,
        colorName: colorName,
        size: size,
        price: price,
        currency: currency,
        imageUrl: imageUrl,
        cartCount: cartCount,
        wearWith: wearWith,
        onGoToCart: onGoToCart,
        onRecommendationTap: onRecommendationTap,
      ),
    );
  }

  String _formatVariant() {
    if (colorName.isEmpty) return size;
    final capitalized = '${colorName[0].toUpperCase()}${colorName.substring(1)}';
    return '$capitalized · $size';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Padding(
      padding: EdgeInsets.only(bottom: context.viewPadding.bottom + 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(10),
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.homeSearchChipBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
            child: Row(
              children: [
                const Icon(Icons.check_rounded, color: AppColors.homeTextPrimary, size: 22),
                const Gap(8),
                Expanded(
                  child: Text(
                    l10n.productAddedToCartTitle,
                    style: const TextStyle(
                      color: AppColors.homeTextPrimary,
                      fontSize: 19,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                BouncyButton(
                  onTap: () => Navigator.of(context).pop(),
                  child: const SizedBox(
                    width: 36,
                    height: 36,
                    child: Center(
                      child: Icon(Icons.close_rounded, color: AppColors.homeTextPrimary, size: 22),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                AppMediaImage(
                  imageUrl: imageUrl,
                  width: 64,
                  height: 78,
                  borderRadius: BorderRadius.circular(12),
                  alignment: Alignment.topCenter,
                ),
                const Gap(14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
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
                      const Gap(4),
                      Text(
                        _formatVariant(),
                        style: const TextStyle(
                          color: AppColors.homeTextSecondary,
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const Gap(6),
                      Text(
                        '${price.thousandFormat()} $currency',
                        style: const TextStyle(
                          color: AppColors.homeTextPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Gap(18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: BouncyButton(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.homeBg,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: AppColors.black),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        l10n.productContinueShopping,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.homeTextPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),
                const Gap(10),
                Expanded(
                  child: BouncyButton(
                    onTap: () {
                      HapticFeedback.mediumImpact();
                      Navigator.of(context).pop();
                      onGoToCart();
                    },
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.black,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        l10n.productGoToCartWithCount(cartCount),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (wearWith.isNotEmpty) ...[
            const Gap(22),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                l10n.productWearWith,
                style: const TextStyle(
                  color: AppColors.homeActionLink,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            const Gap(12),
            SizedBox(
              height: 224,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: wearWith.length,
                separatorBuilder: (_, _) => const Gap(10),
                itemBuilder: (_, index) {
                  final item = wearWith[index];
                  return _WearWithCard(
                    item: item,
                    onTap: () {
                      Navigator.of(context).pop();
                      onRecommendationTap(item);
                    },
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _WearWithCard extends StatelessWidget {
  const _WearWithCard({required this.item, required this.onTap});

  final Map<String, dynamic> item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final imageUrl = '${item['image_url'] ?? ''}';
    final title = '${item['title'] ?? ''}';
    final price = item['price'] as num?;
    final currency = '${item['currency'] ?? '₸'}';
    final subtitle = item['subtitle'] as String?;

    return BouncyButton(
      onTap: onTap,
      child: SizedBox(
        width: 126,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppMediaImage(
              imageUrl: imageUrl,
              width: 126,
              height: 158,
              borderRadius: BorderRadius.circular(14),
              alignment: Alignment.topCenter,
            ),
            const Gap(8),
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 12.5,
                fontWeight: FontWeight.w400,
                height: 1.25,
              ),
            ),
            const Gap(4),
            if (price != null)
              Text(
                '${price.thousandFormat()} $currency',
                style: const TextStyle(
                  color: AppColors.homeTextPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              )
            else if (subtitle != null && subtitle.isNotEmpty)
              Text(
                subtitle,
                style: const TextStyle(
                  color: AppColors.homeTextSecondary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
