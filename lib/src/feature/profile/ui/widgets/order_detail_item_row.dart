import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class OrderDetailItemRow extends StatelessWidget {
  const OrderDetailItemRow({required this.item, super.key});

  final Map<String, dynamic> item;

  @override
  Widget build(BuildContext context) {
    final imageUrl = '${item['image_url'] ?? ''}';
    final title = '${item['title'] ?? ''}';
    final size = '${item['size'] ?? ''}';
    final color = '${item['color'] ?? ''}';
    final price = item['price'] as num? ?? 0;
    final currency = '${item['currency'] ?? '₸'}';
    final variantParts = [if (size.isNotEmpty) size, if (color.isNotEmpty) color];

    return Row(
      children: [
        AppMediaImage(
          imageUrl: imageUrl,
          width: 72,
          height: 94,
          borderRadius: BorderRadius.circular(14),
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
                style: AppTextStyles.fs16w400.copyWith(color: AppColors.black),
              ),
              if (variantParts.isNotEmpty) ...[
                const Gap(4),
                Text(
                  variantParts.join(' · '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.fs14w400.copyWith(color: AppColors.homeTextSecondary),
                ),
              ],
              const Gap(8),
              Text(
                '${price.thousandFormat()} $currency',
                style: AppTextStyles.fs16w500.copyWith(color: AppColors.black),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
