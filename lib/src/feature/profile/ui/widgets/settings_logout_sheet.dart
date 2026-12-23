import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class SettingsLogoutSheet extends StatelessWidget {
  const SettingsLogoutSheet({super.key});

  static Future<bool?> show(BuildContext context) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.homeBg,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const SettingsLogoutSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSizes.pagePadding,
        10,
        AppSizes.pagePadding,
        context.viewPadding.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.homeSearchChipBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const Gap(20),
          Text(
            l10n.settingsLogoutSheetTitle,
            style: AppTextStyles.fs24w400.copyWith(color: AppColors.black),
          ),
          const Gap(10),
          Text(
            l10n.settingsLogoutSheetSubtitle,
            style: AppTextStyles.fs15w400.copyWith(
              color: AppColors.homeTextSecondary,
              height: 1.45,
            ),
          ),
          const Gap(AppGaps.xl),
          BouncyButton(
            onTap: () {
              HapticFeedback.mediumImpact();
              Navigator.of(context).pop(true);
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
                l10n.settingsLogout,
                style: AppTextStyles.fs16w500.copyWith(color: Colors.white),
              ),
            ),
          ),
          const Gap(AppGaps.md),
          BouncyButton(
            onTap: () {
              HapticFeedback.selectionClick();
              Navigator.of(context).pop(false);
            },
            child: Container(
              width: double.infinity,
              height: 54,
              decoration: BoxDecoration(
                color: AppColors.homeBg,
                borderRadius: BorderRadius.circular(100),
                border: Border.all(color: AppColors.black, width: 1.2),
              ),
              alignment: Alignment.center,
              child: Text(
                l10n.settingsStayButton,
                style: AppTextStyles.fs16w500.copyWith(color: AppColors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
