import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_media_image.dart';

class HomeProductCard extends StatelessWidget {
  const HomeProductCard({required this.product, required this.onTap, super.key});

  final Map<String, dynamic> product;
  final VoidCallback onTap;

  static const double cardWidth = 156;
  static const double imageHeight = 208;

  @override
  Widget build(BuildContext context) {
    final imageUrl = '${product['image_url'] ?? ''}';
    final title = '${product['title'] ?? ''}';
    final price = product['price'] as num?;
    final currency = '${product['currency'] ?? '₸'}';

    return BouncyButton(
      onTap: onTap,
      child: SizedBox(
        width: cardWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeMediaImage(
              imageUrl: imageUrl,
              width: cardWidth,
              height: imageHeight,
              borderRadius: BorderRadius.circular(16),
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
            if (price != null) ...[
              const Gap(4),
              Text(
                '${price.thousandFormat()} $currency',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.homeTextPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  height: 1.2,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
