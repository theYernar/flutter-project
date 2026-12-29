import 'package:flutter/material.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class CartEmptyView extends StatelessWidget {
  const CartEmptyView({
    required this.fromFavorites,
    required this.onGoToCatalog,
    required this.onProductTap,
    super.key,
  });

  final List<Map<String, dynamic>> fromFavorites;
  final VoidCallback onGoToCatalog;
  final ValueChanged<Map<String, dynamic>> onProductTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final hasFavorites = fromFavorites.isNotEmpty;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.only(
            top: hasFavorites ? 36 : 0,
            bottom: context.viewPadding.bottom + (hasFavorites ? 116 : 96),
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: (constraints.maxHeight - (context.viewPadding.bottom + 96)).clamp(
                0,
                double.infinity,
              ),
            ),
            child: Column(
              mainAxisAlignment: hasFavorites ? MainAxisAlignment.start : MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 84,
                          height: 84,
                          decoration: const BoxDecoration(
                            color: AppColors.homeSearchFill,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Assets.icons.cart.svg(
                            width: 34,
                            height: 34,
                            colorFilter: const ColorFilter.mode(
                              AppColors.brandBrown,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        const Gap(20),
                        Text(
                          l10n.cartEmptyTitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppColors.homeTextPrimary,
                            fontSize: 24,
                            fontWeight: FontWeight.w300,
                            height: 1.2,
                          ),
                        ),
                        const Gap(10),
                        Text(
                          l10n.cartEmptySubtitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppColors.homeTextSecondary,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            height: 1.45,
                          ),
                        ),
                        const Gap(24),
                        BouncyButton(
                          onTap: onGoToCatalog,
                          child: Container(
                            height: 52,
                            padding: const EdgeInsets.symmetric(horizontal: 34),
                            decoration: BoxDecoration(
                              color: AppColors.black,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  l10n.favoriteGoToCatalog,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (hasFavorites) ...[
                  const Gap(40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      l10n.cartFromFavorites,
                      style: const TextStyle(
                        color: AppColors.homeTextPrimary,
                        fontSize: 19,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  const Gap(14),
                  SizedBox(
                    height: 244,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: fromFavorites.length,
                      separatorBuilder: (_, _) => const Gap(12),
                      itemBuilder: (_, index) {
                        final item = fromFavorites[index];
                        return _FavoriteMiniCard(item: item, onTap: () => onProductTap(item));
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FavoriteMiniCard extends StatelessWidget {
  const _FavoriteMiniCard({required this.item, required this.onTap});

  final Map<String, dynamic> item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final imageUrl = '${item['image_url'] ?? ''}';
    final title = '${item['title'] ?? ''}';
    final price = item['price'] as num? ?? 0;
    final currency = '${item['currency'] ?? '₸'}';

    return BouncyButton(
      onTap: onTap,
      child: SizedBox(
        width: 136,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppMediaImage(
              imageUrl: imageUrl,
              width: 136,
              height: 172,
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
                fontSize: 13,
                fontWeight: FontWeight.w400,
                height: 1.25,
              ),
            ),
            const Gap(4),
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
    );
  }
}
