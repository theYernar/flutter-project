import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class HomeCategoryTabs extends StatelessWidget {
  const HomeCategoryTabs({
    required this.categories,
    required this.selectedCategoryId,
    required this.onCategorySelected,
    this.isLightBackground = false,
    super.key,
  });

  final List<Map<String, dynamic>> categories;
  final String selectedCategoryId;
  final ValueChanged<String> onCategorySelected;
  final bool isLightBackground;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < categories.length; i++) ...[
            if (i > 0) const Gap(24),
            _CategoryTabItem(
              label: '${categories[i]['label'] ?? ''}',
              isActive: categories[i]['id'] == selectedCategoryId,
              isHighlighted: categories[i]['id'] == 'sale',
              isLightBackground: isLightBackground,
              onTap: () {
                HapticFeedback.selectionClick();
                final id = categories[i]['id'] as String?;
                if (id != null) onCategorySelected(id);
              },
            ),
          ],
        ],
      ),
    );
  }
}

class _CategoryTabItem extends StatelessWidget {
  const _CategoryTabItem({
    required this.label,
    required this.isActive,
    required this.isHighlighted,
    required this.isLightBackground,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final bool isHighlighted;
  final bool isLightBackground;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final activeColor = isLightBackground ? AppColors.homeTextPrimary : Colors.white;
    final inactiveColor = activeColor.withValues(alpha: isLightBackground ? 0.6 : 0.72);
    final textColor = (isActive || isHighlighted) ? activeColor : inactiveColor;
    final fontWeight = isHighlighted
        ? FontWeight.w700
        : (isActive ? FontWeight.w500 : FontWeight.w400);

    return BouncyButton(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.only(bottom: 6),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: isActive ? activeColor : Colors.transparent, width: 1.5),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(color: textColor, fontSize: 15, fontWeight: fontWeight, height: 1.2),
        ),
      ),
    );
  }
}
