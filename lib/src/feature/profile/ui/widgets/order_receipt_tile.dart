import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class OrderReceiptTile extends StatelessWidget {
  const OrderReceiptTile({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            HapticFeedback.selectionClick();
            onTap();
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              children: [
                const Icon(Icons.receipt_long_outlined, size: 22, color: AppColors.black),
                const Gap(AppGaps.md),
                Expanded(
                  child: Text(
                    context.localized.ordersElectronicReceipt,
                    style: AppTextStyles.fs16w400.copyWith(color: AppColors.black),
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, size: 22, color: AppColors.homeTextPrimary),
              ],
            ),
          ),
        ),
        const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
      ],
    );
  }
}
