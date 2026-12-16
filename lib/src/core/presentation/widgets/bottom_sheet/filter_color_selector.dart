import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class FilterColorSelector extends StatelessWidget {
  const FilterColorSelector({
    required this.options,
    required this.selectedIds,
    required this.onColorToggled,
    super.key,
  });

  final List<Map<String, dynamic>> options;
  final Set<String> selectedIds;
  final ValueChanged<String> onColorToggled;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final option in options)
          Expanded(
            child: _FilterColorSwatch(
              label: '${option['label'] ?? ''}',
              color: Color(option['color'] as int? ?? 0xFF000000),
              hasBorder: option['has_border'] == true,
              isSelected: selectedIds.contains('${option['id'] ?? ''}'),
              onTap: () {
                HapticFeedback.selectionClick();
                final id = option['id'] as String?;
                if (id != null) onColorToggled(id);
              },
            ),
          ),
      ],
    );
  }
}

class _FilterColorSwatch extends StatelessWidget {
  const _FilterColorSwatch({
    required this.label,
    required this.color,
    required this.hasBorder,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final Color color;
  final bool hasBorder;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BouncyButton(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 38,
            height: 38,
            padding: const EdgeInsets.all(2.5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? AppColors.black : Colors.transparent,
                width: 1.5,
              ),
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: hasBorder && !isSelected
                    ? Border.all(color: AppColors.homeSearchChipBorder)
                    : null,
              ),
            ),
          ),
          const Gap(6),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: isSelected ? AppColors.homeTextPrimary : AppColors.homeActionLink,
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
