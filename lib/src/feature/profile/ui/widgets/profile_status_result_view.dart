import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class ProfileStatusResultView extends StatelessWidget {
  const ProfileStatusResultView({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onActionTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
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
              child: Icon(icon, size: 30, color: AppColors.brandBrown),
            ),
            const Gap(20),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.fs24w400.copyWith(color: AppColors.black),
            ),
            const Gap(10),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.fs15w400.copyWith(
                color: AppColors.homeTextSecondary,
                height: 1.45,
              ),
            ),
            if (actionLabel != null && onActionTap != null) ...[
              const Gap(AppGaps.xl),
              BouncyButton(
                onTap: () {
                  HapticFeedback.mediumImpact();
                  onActionTap!();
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
                    actionLabel!,
                    style: AppTextStyles.fs16w500.copyWith(color: Colors.white),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
