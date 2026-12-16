import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class CatalogSectionTabs extends StatelessWidget {
  const CatalogSectionTabs({
    required this.tabs,
    required this.selectedSectionId,
    required this.onSectionSelected,
    super.key,
  });

  final List<Map<String, dynamic>> tabs;
  final String selectedSectionId;
  final ValueChanged<String> onSectionSelected;

  @override
  Widget build(BuildContext context) {
    if (tabs.isEmpty) return const SizedBox.shrink();

    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.profileDivider)),
      ),
      child: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              for (var i = 0; i < tabs.length; i++) ...[
                if (i > 0) const Gap(24),
                _CatalogTabItem(
                  label: '${tabs[i]['label'] ?? ''}',
                  isActive: tabs[i]['id'] == selectedSectionId,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    final id = tabs[i]['id'] as String?;
                    if (id != null) onSectionSelected(id);
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CatalogTabItem extends StatelessWidget {
  const _CatalogTabItem({required this.label, required this.isActive, required this.onTap});

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BouncyButton(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.only(top: 6, bottom: 10),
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
