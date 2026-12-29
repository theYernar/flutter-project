import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class OrderCancelConfirmDialog extends StatelessWidget {
  const OrderCancelConfirmDialog({required this.orderNumber, super.key});

  final String orderNumber;

  static Future<bool?> show(BuildContext context, {required String orderNumber}) {
    return showDialog<bool>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      builder: (_) => OrderCancelConfirmDialog(orderNumber: orderNumber),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final trimmedNumber = orderNumber.trim();
    final title = trimmedNumber.isNotEmpty
        ? l10n.ordersCancelDialogTitle(trimmedNumber)
        : l10n.ordersCancelDialogTitlePlain;

    return Dialog(
      backgroundColor: AppColors.homeBg,
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 26, 22, 22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.saleAccent.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.error_outline_rounded, size: 26, color: AppColors.saleAccent),
            ),
            const Gap(18),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.fs20w500.copyWith(color: AppColors.black, height: 1.25),
            ),
            const Gap(10),
            Text(
              l10n.ordersCancelDialogSubtitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.fs15w400.copyWith(
                color: AppColors.homeTextSecondary,
                height: 1.4,
              ),
            ),
            const Gap(24),
            BouncyButton(
              onTap: () {
                HapticFeedback.mediumImpact();
                Navigator.of(context).pop(true);
              },
              child: Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.saleAccent,
                  borderRadius: BorderRadius.circular(100),
                ),
                alignment: Alignment.center,
                child: Text(
                  l10n.ordersCancelDialogConfirm,
                  style: AppTextStyles.fs15w500.copyWith(color: Colors.white),
                ),
              ),
            ),
            const Gap(AppGaps.sm),
            BouncyButton(
              onTap: () {
                HapticFeedback.selectionClick();
                Navigator.of(context).pop(false);
              },
              child: Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.homeBg,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: AppColors.black, width: 1.2),
                ),
                alignment: Alignment.center,
                child: Text(
                  l10n.ordersCancelDialogKeep,
                  style: AppTextStyles.fs15w500.copyWith(color: AppColors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
