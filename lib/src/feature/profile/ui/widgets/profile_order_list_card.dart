import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class ProfileOrderListCard extends StatelessWidget {
  const ProfileOrderListCard({required this.order, required this.onTap, this.onRateTap, super.key});

  final Map<String, dynamic> order;
  final VoidCallback onTap;
  final VoidCallback? onRateTap;

  List<String> _extractImageUrls() {
    final items = (order['items'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    if (items.isNotEmpty) {
      return items.map((item) => '${item['image_url'] ?? ''}').toList();
    }
    final fallback = '${order['image_url'] ?? ''}';
    return fallback.isEmpty ? const [] : [fallback];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final status = '${order['status'] ?? ''}';
    final isCancelled = status == 'cancelled';
    final isDelivered = status == 'delivered';
    final statusTitle = '${order['status_title'] ?? ''}';
    final statusSubtitle = '${order['status_subtitle'] ?? ''}';
    final orderNumber = '${order['order_number'] ?? order['id'] ?? ''}';
    final total = order['total'] as num? ?? 0;
    final currency = '${order['currency'] ?? '₸'}';
    final thumbnails = _extractImageUrls();

    return BouncyButton(
      onTap: onTap,
      upperBound: 0.03,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.homeBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.profileCardBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        statusTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.fs17w500.copyWith(
                          color: isCancelled ? AppColors.homeActionLink : AppColors.black,
                        ),
                      ),
                      if (statusSubtitle.isNotEmpty) ...[
                        const Gap(3),
                        Text(
                          statusSubtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.fs14w400.copyWith(
                            color: AppColors.homeTextSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const Gap(AppGaps.sm),
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.homeTextPrimary,
                    size: 22,
                  ),
                ),
              ],
            ),
            if (thumbnails.isNotEmpty) ...[
              const Gap(14),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (var i = 0; i < thumbnails.length; i++) ...[
                      if (i > 0) const Gap(10),
                      AppMediaImage(
                        imageUrl: thumbnails[i],
                        width: 72,
                        height: 94,
                        borderRadius: BorderRadius.circular(14),
                        alignment: Alignment.topCenter,
                      ),
                    ],
                  ],
                ),
              ),
            ],
            const Gap(14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    l10n.ordersNumberLabel(orderNumber),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.fs14w400.copyWith(color: AppColors.homeTextSecondary),
                  ),
                ),
                const Gap(AppGaps.md),
                Text(
                  '${total.thousandFormat()} $currency',
                  style: AppTextStyles.fs16w500.copyWith(color: AppColors.black),
                ),
              ],
            ),
            if (isDelivered && onRateTap != null) ...[
              const Gap(14),
              BouncyButton(
                onTap: () {
                  HapticFeedback.selectionClick();
                  onRateTap!();
                },
                child: Container(
                  width: double.infinity,
                  height: 46,
                  decoration: BoxDecoration(
                    color: AppColors.homeBg,
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(color: AppColors.black, width: 1.2),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    l10n.ordersRatePurchase,
                    style: AppTextStyles.fs15w500.copyWith(color: AppColors.black),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
