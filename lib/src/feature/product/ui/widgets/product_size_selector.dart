import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class ProductSizeSelector extends StatelessWidget {
  const ProductSizeSelector({
    required this.sizes,
    required this.selectedSize,
    required this.onSizeSelected,
    super.key,
  });

  final List<Map<String, dynamic>> sizes;
  final String selectedSize;
  final ValueChanged<String> onSizeSelected;

  @override
  Widget build(BuildContext context) {
    if (sizes.isEmpty) return const SizedBox.shrink();

    return Row(
      children: [
        for (var i = 0; i < sizes.length; i++) ...[
          if (i > 0) const Gap(8),
          Expanded(
            child: _ProductSizePill(
              label: '${sizes[i]['label'] ?? ''}',
              inStock: sizes[i]['in_stock'] != false,
              isSelected: sizes[i]['label'] == selectedSize,
              onTap: () {
                HapticFeedback.selectionClick();
                onSizeSelected('${sizes[i]['label'] ?? ''}');
              },
            ),
          ),
        ],
      ],
    );
  }
}

class _ProductSizePill extends StatelessWidget {
  const _ProductSizePill({
    required this.label,
    required this.inStock,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool inStock;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final pill = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      height: 44,
      decoration: BoxDecoration(
        color: isSelected && inStock ? AppColors.black : AppColors.homeBg,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(
          color: isSelected && inStock ? AppColors.black : AppColors.homeSearchChipBorder,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(
          color: !inStock
              ? AppColors.homeTextSecondary.withValues(alpha: 0.5)
              : (isSelected ? Colors.white : AppColors.homeTextPrimary),
          fontSize: 14,
          fontWeight: FontWeight.w400,
          decoration: inStock ? TextDecoration.none : TextDecoration.lineThrough,
          decorationColor: AppColors.homeTextSecondary.withValues(alpha: 0.5),
        ),
      ),
    );

    if (!inStock) return pill;
    return BouncyButton(onTap: onTap, child: pill);
  }
}
