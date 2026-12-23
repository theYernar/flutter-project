import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class ClubTierProgress extends StatelessWidget {
  const ClubTierProgress({
    required this.currentTier,
    required this.nextTier,
    required this.progress,
    required this.remainingAmount,
    required this.currency,
    super.key,
  });

  final String currentTier;
  final String nextTier;
  final double progress;
  final num remainingAmount;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final clamped = progress.clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.pagePadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(currentTier, style: AppTextStyles.fs15w400.copyWith(color: AppColors.black)),
              if (nextTier.isNotEmpty)
                Text(
                  nextTier,
                  style: AppTextStyles.fs15w400.copyWith(color: AppColors.homeTextSecondary),
                ),
            ],
          ),
          const Gap(AppGaps.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Container(
              width: double.infinity,
              height: 6,
              color: AppColors.homeSearchFill,
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: clamped,
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: AppColors.brandBrown,
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ),
            ),
          ),
          if (remainingAmount > 0) ...[
            const Gap(AppGaps.sm),
            Text(
              context.localized.clubRemainingSpend(remainingAmount.thousandFormat(), currency),
              style: AppTextStyles.fs13w400.copyWith(color: AppColors.homeTextSecondary),
            ),
          ],
        ],
      ),
    );
  }
}
