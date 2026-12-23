import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class ProfilePhoneDisplayField extends StatelessWidget {
  const ProfilePhoneDisplayField({required this.phone, required this.onChangeTap, super.key});

  final String phone;
  final VoidCallback onChangeTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final displayPhone = phone.trim().isNotEmpty ? phone.trim() : '+7 ··· ··· ·· ··';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          constraints: const BoxConstraints(minHeight: 68),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.homeBg,
            borderRadius: BorderRadius.circular(AppRadius.input),
            border: Border.all(color: AppColors.authInputBorder),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      l10n.authPhoneLabel,
                      style: AppTextStyles.fs12w400.copyWith(color: AppColors.homeTextSecondary),
                    ),
                    const Gap(AppGaps.xs),
                    Text(
                      displayPhone,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.fs17w400.copyWith(color: AppColors.black, height: 1.25),
                    ),
                  ],
                ),
              ),
              const Gap(AppGaps.md),
              BouncyButton(
                onTap: () {
                  HapticFeedback.selectionClick();
                  onChangeTap();
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    l10n.profileChangePhoneAction,
                    style: AppTextStyles.fs15w400.copyWith(
                      color: AppColors.black,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const Gap(6),
        Text(
          l10n.profilePhoneLoginHint,
          style: AppTextStyles.fs13w400.copyWith(color: AppColors.homeTextSecondary),
        ),
      ],
    );
  }
}
