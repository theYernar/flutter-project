import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

enum PaymentFailedAction { changeCard, retry }

class PaymentFailedSheet extends StatelessWidget {
  const PaymentFailedSheet({this.cardLabel, super.key});

  final String? cardLabel;

  static Future<PaymentFailedAction?> show(BuildContext context, {String? cardLabel}) {
    return showModalBottomSheet<PaymentFailedAction>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.homeBg,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => PaymentFailedSheet(cardLabel: cardLabel),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final hasCard = cardLabel != null && cardLabel!.trim().isNotEmpty;
    final message = hasCard
        ? l10n.paymentFailedCardMessage(cardLabel!.trim())
        : l10n.paymentFailedGenericMessage;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 10, 16, context.viewPadding.bottom + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.homeSearchChipBorder,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const Gap(24),
          Container(
            width: 76,
            height: 76,
            decoration: const BoxDecoration(color: Color(0xFFF6EBE8), shape: BoxShape.circle),
            alignment: Alignment.center,
            child: const Icon(Icons.error_outline_rounded, size: 32, color: AppColors.saleAccent),
          ),
          const Gap(20),
          Text(
            l10n.paymentFailedTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.homeTextPrimary,
              fontSize: 24,
              fontWeight: FontWeight.w300,
              height: 1.2,
            ),
          ),
          const Gap(10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.homeTextSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 1.45,
              ),
            ),
          ),
          const Gap(24),
          BouncyButton(
            onTap: () {
              HapticFeedback.mediumImpact();
              Navigator.of(context).pop(PaymentFailedAction.changeCard);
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
                l10n.paymentFailedPayAnotherCard,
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
            onTap: () {
              HapticFeedback.selectionClick();
              Navigator.of(context).pop(PaymentFailedAction.retry);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Text(
                l10n.paymentFailedTryAgain,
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
    );
  }
}
