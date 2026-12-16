import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class HomeSearchCategoryTabs extends StatelessWidget {
  const HomeSearchCategoryTabs({
    required this.categories,
    required this.selectedCategoryId,
    required this.onCategorySelected,
    super.key,
  });

  final List<Map<String, dynamic>> categories;
  final String selectedCategoryId;
  final ValueChanged<String> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) return const SizedBox.shrink();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          for (var i = 0; i < categories.length; i++) ...[
            if (i > 0) const Gap(24),
            _SearchCategoryTab(
              label: '${categories[i]['label'] ?? ''}',
              isActive: categories[i]['id'] == selectedCategoryId,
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

class _SearchCategoryTab extends StatelessWidget {
  const _SearchCategoryTab({required this.label, required this.isActive, required this.onTap});

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BouncyButton(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.only(bottom: 6),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? AppColors.homeTextPrimary : Colors.transparent,
              width: 1.5,
            ),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? AppColors.homeTextPrimary : AppColors.homeActionLink,
            fontSize: 15,
            fontWeight: isActive ? FontWeight.w500 : FontWeight.w400,
            height: 1.2,
          ),
        ),
      ),
    );
  }
}
