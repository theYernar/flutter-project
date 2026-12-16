import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class LookbookTabs extends StatelessWidget {
  const LookbookTabs({
    required this.tabs,
    required this.selectedTabId,
    required this.onTabSelected,
    super.key,
  });

  final List<Map<String, dynamic>> tabs;
  final String selectedTabId;
  final ValueChanged<String> onTabSelected;

  @override
  Widget build(BuildContext context) {
    if (tabs.isEmpty) return const SizedBox.shrink();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          for (var i = 0; i < tabs.length; i++) ...[
            if (i > 0) const Gap(24),
            _LookbookTabItem(
              label: '${tabs[i]['label'] ?? ''}',
              isActive: '${tabs[i]['id'] ?? ''}' == selectedTabId,
              onTap: () {
                HapticFeedback.selectionClick();
                onTabSelected('${tabs[i]['id'] ?? 'all'}');
              },
            ),
          ],
        ],
      ),
    );
  }
}

class _LookbookTabItem extends StatelessWidget {
  const _LookbookTabItem({required this.label, required this.isActive, required this.onTap});

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BouncyButton(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.only(top: 6, bottom: 8),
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
            fontSize: 15.5,
            fontWeight: isActive ? FontWeight.w500 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
