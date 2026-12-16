import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class CartSummarySection extends StatelessWidget {
  const CartSummarySection({
    required this.totalQuantity,
    required this.subtotal,
    required this.discountAmount,
    required this.total,
    required this.currency,
    required this.onCheckoutTap,
    this.promoCode,
    super.key,
  });

  final int totalQuantity;
  final num subtotal;
  final num discountAmount;
  final num total;
  final String currency;
  final String? promoCode;
  final VoidCallback onCheckoutTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.cartProductsCount(totalQuantity),
                style: const TextStyle(
                  color: AppColors.homeActionLink,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                '${subtotal.thousandFormat()} $currency',
                style: const TextStyle(
                  color: AppColors.homeActionLink,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          if (discountAmount > 0 && promoCode != null) ...[
            const Gap(8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.cartDiscountLabel(promoCode!),
                  style: const TextStyle(
                    color: AppColors.saleAccent,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  '−${discountAmount.thousandFormat()} $currency',
                  style: const TextStyle(
                    color: AppColors.saleAccent,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
          const Gap(8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.cartDelivery,
                style: const TextStyle(
                  color: AppColors.homeActionLink,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                l10n.cartDeliveryNextStep,
                style: const TextStyle(
                  color: AppColors.homeActionLink,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          const Divider(height: 28, thickness: 1, color: AppColors.profileDivider),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.cartTotal,
                style: const TextStyle(
                  color: AppColors.homeTextPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                '${total.thousandFormat()} $currency',
                style: const TextStyle(
                  color: AppColors.homeTextPrimary,
                  fontSize: 19,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const Gap(20),
          BouncyButton(
            onTap: () {
              HapticFeedback.mediumImpact();
              onCheckoutTap();
            },
            child: Container(
              width: double.infinity,
              height: 54,
              decoration: BoxDecoration(
                color: AppColors.black,
                borderRadius: BorderRadius.circular(100),
              ),
              alignment: Alignment.center,
              child: Text(
                l10n.cartCheckout(total.thousandFormat(), currency),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
