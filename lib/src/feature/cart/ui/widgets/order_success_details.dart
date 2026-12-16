import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class OrderSuccessDetails extends StatelessWidget {
  const OrderSuccessDetails({
    required this.deliveryMethod,
    required this.slotLabel,
    required this.address,
    required this.items,
    super.key,
  });

  final String deliveryMethod;
  final String slotLabel;
  final String address;
  final List<Map<String, dynamic>> items;

  String _formatSlotInline(String raw) {
    if (raw.isEmpty) return raw;
    return '${raw[0].toLowerCase()}${raw.substring(1)}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final isPickup = deliveryMethod == 'pickup';
    final deliveryText = isPickup
        ? l10n.orderSuccessPickupReady(_formatSlotInline(slotLabel))
        : l10n.orderSuccessCourierDelivery(_formatSlotInline(slotLabel));

    return Column(
      children: [
        const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            children: [
              Icon(
                isPickup ? Icons.storefront_outlined : Icons.local_shipping_outlined,
                size: 20,
                color: AppColors.homeTextPrimary,
              ),
              const Gap(14),
              Expanded(
                child: Text(
                  deliveryText,
                  style: const TextStyle(
                    color: AppColors.homeTextPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 20, color: AppColors.homeTextPrimary),
              const Gap(14),
              Expanded(
                child: Text(
                  address,
                  style: const TextStyle(
                    color: AppColors.homeTextPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
        if (items.isNotEmpty) ...[
          const Gap(24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < items.length && i < 3; i++) ...[
                if (i > 0) const Gap(10),
                AppMediaImage(
                  imageUrl: '${items[i]['image_url'] ?? ''}',
                  width: 90,
                  height: 118,
                  borderRadius: BorderRadius.circular(14),
                  alignment: Alignment.topCenter,
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }
}
