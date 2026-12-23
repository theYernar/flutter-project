import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/profile/bloc/profile_orders_cubit.dart';

class ProfileOrdersEmptyView extends StatelessWidget {
  const ProfileOrdersEmptyView({required this.tab, required this.onGoToCatalogTap, super.key});

  final ProfileOrdersTab tab;
  final VoidCallback onGoToCatalogTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final title = switch (tab) {
      ProfileOrdersTab.active => l10n.ordersEmptyActiveTitle,
      ProfileOrdersTab.completed => l10n.ordersEmptyCompletedTitle,
    };
    final subtitle = switch (tab) {
      ProfileOrdersTab.active => l10n.ordersEmptyActiveSubtitle,
      ProfileOrdersTab.completed => l10n.ordersEmptyCompletedSubtitle,
    };

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 76,
              height: 76,
              decoration: const BoxDecoration(
                color: AppColors.homeSearchFill,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.inventory_2_outlined, size: 30, color: AppColors.brandBrown),
            ),
            const Gap(20),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.fs22w400.copyWith(color: AppColors.black),
            ),
            const Gap(AppGaps.sm),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.fs15w400.copyWith(
                color: AppColors.homeTextSecondary,
                height: 1.4,
              ),
            ),
            const Gap(AppGaps.xl),
            BouncyButton(
              onTap: () {
                HapticFeedback.mediumImpact();
                onGoToCatalogTap();
              },
              child: Container(
                width: double.infinity,
                height: 54,
                decoration: BoxDecoration(
                  color: AppColors.black,
                  borderRadius: BorderRadius.circular(100),
                ),
                alignment: Alignment.center,
                child: Text(
                  l10n.profileGoToCatalog,
                  style: AppTextStyles.fs16w500.copyWith(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
