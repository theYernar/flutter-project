import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_greeting_label.dart';

class ProfileGuestSection extends StatelessWidget {
  const ProfileGuestSection({required this.onSignInTap, super.key});

  final VoidCallback onSignInTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.pagePadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ProfileGreetingLabel(),
          const Gap(AppGaps.xs),
          Text(
            l10n.profileGuestTitle,
            style: const TextStyle(
              color: AppColors.homeTextPrimary,
              fontSize: 34,
              fontWeight: FontWeight.w300,
              height: 1.15,
            ),
          ),
          const Gap(AppGaps.md),
          Text(
            l10n.profileGuestSubtitle,
            style: AppTextStyles.fs15w400.copyWith(
              color: AppColors.homeTextSecondary,
              height: 1.45,
            ),
          ),
          const Gap(AppGaps.xl),
          BouncyButton(
            onTap: () {
              HapticFeedback.mediumImpact();
              onSignInTap();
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
                l10n.profileGuestSignInButton,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.fs16w500.copyWith(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
