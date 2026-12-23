import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class ClubBonusTransactionTile extends StatelessWidget {
  const ClubBonusTransactionTile({
    required this.title,
    required this.date,
    required this.amount,
    super.key,
  });

  final String title;
  final String date;
  final num amount;

  @override
  Widget build(BuildContext context) {
    final isPositive = amount > 0;
    final formatted = amount.abs().thousandFormat();
    final amountText = isPositive ? '+ $formatted' : '– $formatted';

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.fs16w400.copyWith(color: AppColors.black),
                    ),
                    if (date.isNotEmpty) ...[
                      const Gap(4),
                      Text(
                        date,
                        style: AppTextStyles.fs13w400.copyWith(color: AppColors.homeTextSecondary),
                      ),
                    ],
                  ],
                ),
              ),
              const Gap(AppGaps.md),
              Text(
                amountText,
                style: AppTextStyles.fs16w500.copyWith(
                  color: isPositive ? AppColors.ratingGreen : AppColors.black,
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
      ],
    );
  }
}
