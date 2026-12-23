import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class ProfileEmptyOrdersCard extends StatelessWidget {
  const ProfileEmptyOrdersCard({required this.onGoToCatalogTap, super.key});

  final VoidCallback onGoToCatalogTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.pagePadding),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        decoration: BoxDecoration(
          color: AppColors.homeBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.profileCardBorder),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.profileOrdersEmptyTitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.fs15w400.copyWith(color: AppColors.homeTextSecondary),
            ),
            const Gap(AppGaps.lg),
            BouncyButton(
              onTap: () {
                HapticFeedback.selectionClick();
                onGoToCatalogTap();
              },
              child: Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 28),
                decoration: BoxDecoration(
                  color: AppColors.homeBg,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: AppColors.black, width: 1.2),
                ),
                alignment: Alignment.center,
                child: Text(
                  l10n.profileGoToCatalog,
                  style: AppTextStyles.fs15w500.copyWith(color: AppColors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
