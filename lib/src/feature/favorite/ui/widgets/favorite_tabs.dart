import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class FavoriteTabs extends StatelessWidget {
  const FavoriteTabs({
    required this.selectedTab,
    required this.itemsCount,
    required this.looksCount,
    required this.onTabSelected,
    super.key,
  });

  final String selectedTab;
  final int itemsCount;
  final int looksCount;
  final ValueChanged<String> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.profileDivider)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            _FavoriteTabItem(
              label: l10n.favoriteTabItems(itemsCount),
              isActive: selectedTab == 'items',
              onTap: () {
                HapticFeedback.selectionClick();
                onTabSelected('items');
              },
            ),
            const Gap(24),
            _FavoriteTabItem(
              label: l10n.favoriteTabLooks(looksCount),
              isActive: selectedTab == 'looks',
              onTap: () {
                HapticFeedback.selectionClick();
                onTabSelected('looks');
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _FavoriteTabItem extends StatelessWidget {
  const _FavoriteTabItem({required this.label, required this.isActive, required this.onTap});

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
