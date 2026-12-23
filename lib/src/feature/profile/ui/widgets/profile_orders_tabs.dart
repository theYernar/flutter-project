import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/profile/bloc/profile_orders_cubit.dart';

class ProfileOrdersTabs extends StatelessWidget {
  const ProfileOrdersTabs({required this.selectedTab, required this.onTabSelected, super.key});

  final ProfileOrdersTab selectedTab;
  final ValueChanged<ProfileOrdersTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.pagePadding),
      child: Container(
        height: 48,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.homeSearchFill,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Row(
          children: [
            Expanded(
              child: _OrdersTabSegment(
                label: l10n.ordersTabActive,
                isSelected: selectedTab == ProfileOrdersTab.active,
                onTap: () => onTabSelected(ProfileOrdersTab.active),
              ),
            ),
            Expanded(
              child: _OrdersTabSegment(
                label: l10n.ordersTabCompleted,
                isSelected: selectedTab == ProfileOrdersTab.completed,
                onTap: () => onTabSelected(ProfileOrdersTab.completed),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrdersTabSegment extends StatelessWidget {
  const _OrdersTabSegment({required this.label, required this.isSelected, required this.onTap});

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.black : Colors.transparent,
          borderRadius: BorderRadius.circular(100),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: isSelected
              ? AppTextStyles.fs15w500.copyWith(color: Colors.white)
              : AppTextStyles.fs15w400.copyWith(color: AppColors.homeActionLink),
        ),
      ),
    );
  }
}
