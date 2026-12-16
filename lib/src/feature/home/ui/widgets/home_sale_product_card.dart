import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class HomeSaleProductCard extends StatelessWidget {
  const HomeSaleProductCard({required this.product, required this.onTap, super.key});

  final Map<String, dynamic> product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final imageUrl = '${product['image_url'] ?? ''}';
    final title = '${product['title'] ?? ''}';
    final salePrice = product['sale_price'] as num?;
    final originalPrice = product['original_price'] as num?;
    final discountPercent = product['discount_percent'] as num?;
    final currency = '${product['currency'] ?? '₸'}';

    return BouncyButton(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                AppMediaImage(
                  imageUrl: imageUrl,
                  borderRadius: BorderRadius.circular(18),
                  alignment: Alignment.topCenter,
                ),
                if (discountPercent != null && discountPercent > 0)
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.saleAccent,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        '−${discountPercent.toInt()}%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          height: 1.0,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const Gap(8),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.homeTextPrimary,
              fontSize: 13.5,
              fontWeight: FontWeight.w400,
              height: 1.25,
            ),
          ),
          const Gap(4),
          Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (salePrice != null)
                Text(
                  '${salePrice.thousandFormat()} $currency',
                  style: const TextStyle(
                    color: AppColors.saleAccent,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                  ),
                ),
              if (originalPrice != null)
                Text(
                  '${originalPrice.thousandFormat()} $currency',
                  style: const TextStyle(
                    color: AppColors.homeTextSecondary,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.lineThrough,
                    decorationColor: AppColors.homeTextSecondary,
                    height: 1.2,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
