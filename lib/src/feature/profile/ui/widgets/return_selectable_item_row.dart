import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/order_detail_item_row.dart';

class ReturnSelectableItemRow extends StatelessWidget {
  const ReturnSelectableItemRow({
    required this.item,
    required this.isSelected,
    required this.onToggle,
    super.key,
  });

  final Map<String, dynamic> item;
  final bool isSelected;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onToggle();
      },
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Row(
              children: [
                Expanded(child: OrderDetailItemRow(item: item)),
                const Gap(AppGaps.md),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 140),
                  width: AppSizes.checkbox,
                  height: AppSizes.checkbox,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.black : AppColors.homeBg,
                    borderRadius: BorderRadius.circular(7),
                    border: Border.all(
                      color: isSelected ? AppColors.black : AppColors.authInputBorder,
                      width: 1.5,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: isSelected
                      ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
                      : null,
                ),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
        ],
      ),
    );
  }
}
