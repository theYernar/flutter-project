import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/order_delivery_info_card.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/order_detail_action_bar.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/order_detail_item_row.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/order_payment_summary.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/order_receipt_tile.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/order_status_timeline.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';

@RoutePage()
class OrderDetailPage extends StatelessWidget {
  const OrderDetailPage({required this.order, super.key});

  final Map<String, dynamic> order;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final orderNumber = '${order['order_number'] ?? order['id'] ?? ''}';
    final status = '${order['status'] ?? ''}';
    final isDelivered = status == 'delivered';
    final isCancelled = status == 'cancelled';
    final isActive = !isDelivered && !isCancelled;

    final detailTitle = '${order['detail_title'] ?? order['status_title'] ?? ''}';
    final detailSubtitle = '${order['detail_subtitle'] ?? order['status_subtitle'] ?? ''}';
    final timeline = (order['timeline'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    final items = (order['items'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    final deliveryMethod = '${order['delivery_method'] ?? 'courier'}';
    final address = '${order['address'] ?? ''}';
    final recipient = '${order['recipient'] ?? ''}';
    final total = order['total'] as num? ?? 0;
    final deliveryFee = order['delivery_fee'] as num? ?? 0;
    final itemsTotal = total - deliveryFee;
    final currency = '${order['currency'] ?? '₸'}';
    final paymentCardLast4 = '${order['payment_card_last4'] ?? ''}';

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              ProfileSubpageHeader(
                title: l10n.ordersDetailHeader(orderNumber),
                onBackTap: () => context.router.maybePop(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    AppSizes.pagePadding,
                    12,
                    AppSizes.pagePadding,
                    isCancelled ? context.viewPadding.bottom + 24 : 24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        detailTitle,
                        style: const TextStyle(
                          color: AppColors.black,
                          fontSize: 30,
                          fontWeight: FontWeight.w400,
                          height: 1.15,
                        ),
                      ),
                      if (detailSubtitle.isNotEmpty) ...[
                        const Gap(6),
                        Text(
                          detailSubtitle,
                          style: AppTextStyles.fs15w400.copyWith(
                            color: AppColors.homeTextSecondary,
                            height: 1.35,
                          ),
                        ),
                      ],
                      if (isActive && timeline.isNotEmpty) ...[
                        const Gap(AppGaps.xl),
                        OrderStatusTimeline(steps: timeline),
                      ],
                      if (items.isNotEmpty) ...[
                        const Gap(AppGaps.xl),
                        for (var i = 0; i < items.length; i++) ...[
                          if (i > 0) const Gap(AppGaps.md),
                          OrderDetailItemRow(item: items[i]),
                        ],
                      ],
                      const Gap(18),
                      const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
                      const Gap(AppGaps.lg),
                      OrderDeliveryInfoCard(
                        deliveryMethod: deliveryMethod,
                        address: address,
                        recipient: recipient,
                      ),
                      if (isDelivered) ...[
                        const Gap(20),
                        OrderPaymentSummary(
                          itemsTotal: itemsTotal,
                          deliveryFee: deliveryFee,
                          total: total,
                          currency: currency,
                          paymentCardLast4: paymentCardLast4,
                        ),
                        const Gap(18),
                        OrderReceiptTile(onTap: () {}),
                      ],
                    ],
                  ),
                ),
              ),
              if (isActive)
                OrderDetailActionBar(
                  secondaryLabel: l10n.ordersActionCancel,
                  primaryLabel: l10n.ordersActionContact,
                  onSecondaryTap: () {},
                  onPrimaryTap: () {},
                )
              else if (isDelivered)
                OrderDetailActionBar(
                  secondaryLabel: l10n.ordersActionReturn,
                  primaryLabel: l10n.ordersActionRate,
                  onSecondaryTap: () => context.router.push(OrderReturnItemsRoute(order: order)),
                  onPrimaryTap: () => context.router.push(OrderReviewRoute(order: order)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
