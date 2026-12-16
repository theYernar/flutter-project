import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class SelectionSizeSection extends StatelessWidget {
  const SelectionSizeSection({
    required this.sizes,
    required this.selectedSize,
    required this.recommendedSize,
    required this.onSizeSelected,
    super.key,
  });

  final List<Map<String, dynamic>> sizes;
  final String selectedSize;
  final String recommendedSize;
  final ValueChanged<String> onSizeSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.filterSize,
              style: const TextStyle(
                color: AppColors.homeActionLink,
                fontSize: 13.5,
                fontWeight: FontWeight.w400,
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.auto_awesome_outlined, size: 15, color: AppColors.brandBrown),
                const Gap(5),
                Text(
                  l10n.selectionSizeByPhoto(recommendedSize),
                  style: const TextStyle(
                    color: AppColors.homeActionLink,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
        const Gap(10),
        Row(
          children: [
            for (var i = 0; i < sizes.length; i++) ...[
              if (i > 0) const Gap(8),
              Expanded(
                child: _SizePill(
                  label: '${sizes[i]['label'] ?? ''}',
                  inStock: sizes[i]['in_stock'] != false,
                  isSelected: '${sizes[i]['label'] ?? ''}' == selectedSize,
                  isRecommended: '${sizes[i]['label'] ?? ''}' == recommendedSize,
                  onTap: () => onSizeSelected('${sizes[i]['label'] ?? ''}'),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _SizePill extends StatelessWidget {
  const _SizePill({
    required this.label,
    required this.inStock,
    required this.isSelected,
    required this.isRecommended,
    required this.onTap,
  });

  final String label;
  final bool inStock;
  final bool isSelected;
  final bool isRecommended;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BouncyButton(
      onTap: () {
        if (!inStock) return;
        HapticFeedback.selectionClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        height: 44,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.black : AppColors.homeBg,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: isSelected
                ? AppColors.black
                : inStock
                ? AppColors.homeSearchChipBorder
                : AppColors.profileDivider,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                color: !inStock
                    ? AppColors.homeSearchHint
                    : isSelected
                    ? Colors.white
                    : AppColors.homeTextPrimary,
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                decoration: inStock ? null : TextDecoration.lineThrough,
                decorationColor: AppColors.homeSearchHint,
              ),
            ),
            if (isRecommended && inStock)
              Positioned(
                top: 7,
                right: 10,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFFD2B99E) : AppColors.brandBrown,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
