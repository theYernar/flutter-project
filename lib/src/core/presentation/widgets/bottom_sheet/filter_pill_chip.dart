import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class FilterPillChip extends StatelessWidget {
  const FilterPillChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.expand = false,
    super.key,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    return BouncyButton(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: expand ? double.infinity : null,
        height: expand ? 40 : null,
        padding: expand
            ? const EdgeInsets.symmetric(horizontal: 8)
            : const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.black : AppColors.homeBg,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: isSelected ? AppColors.black : AppColors.homeSearchChipBorder),
        ),
        alignment: expand ? Alignment.center : null,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.homeTextPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.1,
          ),
        ),
      ),
    );
  }
}
