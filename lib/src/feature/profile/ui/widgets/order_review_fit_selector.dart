import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/profile/bloc/order_review_cubit.dart';

class OrderReviewFitSelector extends StatelessWidget {
  const OrderReviewFitSelector({required this.selectedFit, required this.onFitSelected, super.key});

  final OrderReviewFit? selectedFit;
  final ValueChanged<OrderReviewFit> onFitSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.reviewFitTitle, style: AppTextStyles.fs16w500.copyWith(color: AppColors.black)),
        const Gap(AppGaps.md),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _FitChip(
              label: l10n.reviewFitSmall,
              isSelected: selectedFit == OrderReviewFit.runsSmall,
              onTap: () => onFitSelected(OrderReviewFit.runsSmall),
            ),
            _FitChip(
              label: l10n.reviewFitTrue,
              isSelected: selectedFit == OrderReviewFit.trueToSize,
              onTap: () => onFitSelected(OrderReviewFit.trueToSize),
            ),
            _FitChip(
              label: l10n.reviewFitLarge,
              isSelected: selectedFit == OrderReviewFit.runsLarge,
              onTap: () => onFitSelected(OrderReviewFit.runsLarge),
            ),
          ],
        ),
      ],
    );
  }
}

class _FitChip extends StatelessWidget {
  const _FitChip({required this.label, required this.isSelected, required this.onTap});

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.black : AppColors.homeBg,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: isSelected ? AppColors.black : AppColors.profileCardBorder),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: (isSelected ? AppTextStyles.fs14w500 : AppTextStyles.fs14w400).copyWith(
                color: isSelected ? Colors.white : AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
