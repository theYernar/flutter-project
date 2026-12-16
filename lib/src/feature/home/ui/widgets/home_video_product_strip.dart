import 'package:flutter/material.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class HomeVideoProductStrip extends StatelessWidget {
  const HomeVideoProductStrip({required this.products, required this.onProductTap, super.key});

  final List<Map<String, dynamic>> products;
  final ValueChanged<Map<String, dynamic>> onProductTap;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Assets.icons.cart.svg(
                width: 17,
                height: 17,
                colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
              const Gap(8),
              Text(
                context.localized.videoItemsInClip(products.length),
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 13.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        const Gap(12),
        SizedBox(
          height: 76,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: products.length,
            separatorBuilder: (_, _) => const Gap(10),
            itemBuilder: (_, index) {
              final item = products[index];
              return _VideoProductCard(item: item, onTap: () => onProductTap(item));
            },
          ),
        ),
      ],
    );
  }
}

class _VideoProductCard extends StatelessWidget {
  const _VideoProductCard({required this.item, required this.onTap});

  final Map<String, dynamic> item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final price = (item['price'] as num?) ?? 0;
    final currency = '${item['currency'] ?? '₸'}';

    return BouncyButton(
      onTap: onTap,
      child: Container(
        width: 210,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.96),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            AppMediaImage(
              imageUrl: '${item['image_url'] ?? ''}',
              width: 48,
              height: 60,
              borderRadius: BorderRadius.circular(11),
              alignment: Alignment.topCenter,
            ),
            const Gap(10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${item['title'] ?? ''}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.homeTextPrimary,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w400,
                      height: 1.2,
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
          ],
        ),
      ),
    );
  }
}
