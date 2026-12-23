import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class OrderDeliveryInfoCard extends StatelessWidget {
  const OrderDeliveryInfoCard({
    required this.deliveryMethod,
    required this.address,
    required this.recipient,
    super.key,
  });

  final String deliveryMethod;
  final String address;
  final String recipient;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final methodLabel = deliveryMethod == 'pickup'
        ? l10n.ordersDeliveryPickup
        : l10n.ordersDeliveryCourier;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.homeSearchFill,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            methodLabel,
            style: AppTextStyles.fs13w400.copyWith(color: AppColors.homeTextSecondary),
          ),
          if (address.isNotEmpty) ...[
            const Gap(AppGaps.xs),
            Text(
              address,
              style: AppTextStyles.fs15w400.copyWith(color: AppColors.black, height: 1.35),
            ),
          ],
          if (recipient.isNotEmpty) ...[
            const Gap(AppGaps.xs),
            Text(
              l10n.ordersRecipientLabel(recipient),
              style: AppTextStyles.fs14w400.copyWith(color: AppColors.homeTextSecondary),
            ),
          ],
        ],
      ),
    );
  }
}
