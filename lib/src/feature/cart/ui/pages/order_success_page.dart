import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/order_success_details.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/order_success_header.dart';

@RoutePage()
class OrderSuccessPage extends StatelessWidget {
  const OrderSuccessPage({required this.order, super.key});

  final Map<String, dynamic> order;

  void _continueShopping(BuildContext context) {
    HapticFeedback.selectionClick();
    context.router.popUntilRoot();
  }

  void _trackOrder(BuildContext context) {
    HapticFeedback.mediumImpact();
    context.router.popUntilRoot();
    context.router.push(const ProfileRoute());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final orderNumber = '${order['order_number'] ?? '78412'}';
    final totalQuantity = (order['total_quantity'] as int?) ?? 0;
    final total = (order['total'] as num?) ?? 0;
    final currency = '${order['currency'] ?? '₸'}';
    final deliveryMethod = '${order['delivery_method'] ?? 'courier'}';
    final slotLabel = '${order['delivery_slot_label'] ?? ''}';
    final address = '${order['address'] ?? ''}';
    final items = (order['items'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              OrderSuccessHeader(onCloseTap: () => _continueShopping(context)),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                  child: Column(
                    children: [
                      Assets.icons.eLogoOutline.svg(width: 112, height: 112),
                      const Gap(20),
                      Text(
                        l10n.orderSuccessHeading,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.homeTextPrimary,
                          fontSize: 28,
                          fontWeight: FontWeight.w300,
                          height: 1.2,
                        ),
                      ),
                      const Gap(10),
                      Text(
                        l10n.orderSuccessMeta(
                          total.thousandFormat(),
                          totalQuantity,
                          currency,
                          orderNumber,
                        ),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.homeTextSecondary,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const Gap(28),
                      OrderSuccessDetails(
                        deliveryMethod: deliveryMethod,
                        slotLabel: slotLabel,
                        address: address,
                        items: items,
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(16, 12, 16, context.viewPadding.bottom + 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    BouncyButton(
                      onTap: () => _trackOrder(context),
                      child: Container(
                        width: double.infinity,
                        height: 54,
                        decoration: BoxDecoration(
                          color: AppColors.black,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          l10n.orderSuccessTrackOrder,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    const Gap(16),
                    BouncyButton(
                      onTap: () => _continueShopping(context),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        child: Text(
                          l10n.productContinueShopping,
                          style: const TextStyle(
                            color: AppColors.homeTextPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.homeTextPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
