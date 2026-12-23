import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class OrderPaymentSummary extends StatelessWidget {
  const OrderPaymentSummary({
    required this.itemsTotal,
    required this.deliveryFee,
    required this.total,
    required this.currency,
    this.paymentCardLast4 = '',
    super.key,
  });

  final num itemsTotal;
  final num deliveryFee;
  final num total;
  final String currency;
  final String paymentCardLast4;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final deliveryValue = deliveryFee <= 0
        ? l10n.ordersSummaryDeliveryFree
        : '${deliveryFee.thousandFormat()} $currency';

    return Column(
      children: [
        _OrderSummaryRow(
          label: l10n.ordersSummaryItems,
          value: '${itemsTotal.thousandFormat()} $currency',
        ),
        const Gap(10),
        _OrderSummaryRow(label: l10n.ordersSummaryDelivery, value: deliveryValue),
        if (paymentCardLast4.isNotEmpty) ...[
          const Gap(10),
          _OrderSummaryRow(
            label: l10n.ordersSummaryPayment,
            value: l10n.ordersSummaryPaymentCard(paymentCardLast4),
          ),
        ],
        const Gap(14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.ordersSummaryTotal,
              style: AppTextStyles.fs17w500.copyWith(color: AppColors.black),
            ),
            Text(
              '${total.thousandFormat()} $currency',
              style: AppTextStyles.fs17w500.copyWith(color: AppColors.black),
            ),
          ],
        ),
      ],
    );
  }
}

class _OrderSummaryRow extends StatelessWidget {
  const _OrderSummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.fs15w400.copyWith(color: AppColors.homeTextSecondary)),
        const Gap(AppGaps.md),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppTextStyles.fs15w400.copyWith(color: AppColors.homeActionLink),
          ),
        ),
      ],
    );
  }
}
