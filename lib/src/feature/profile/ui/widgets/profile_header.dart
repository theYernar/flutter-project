import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({required this.onSettingsTap, this.onBackTap, super.key});

  final VoidCallback onSettingsTap;
  final VoidCallback? onBackTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (onBackTap != null)
              Align(
                alignment: Alignment.centerLeft,
                child: BouncyButton(
                  onTap: onBackTap!,
                  child: const SizedBox(
                    width: 40,
                    height: 40,
                    child: Center(
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: AppColors.homeTextPrimary,
                        size: 19,
                      ),
                    ),
                  ),
                ),
              ),
            Text(
              context.localized.profileTitle,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                letterSpacing: 3.2,
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: BouncyButton(
                onTap: onSettingsTap,
                child: const SizedBox(
                  width: 40,
                  height: 40,
                  child: Center(
                    child: Icon(
                      Icons.settings_outlined,
                      color: AppColors.homeTextPrimary,
                      size: 23,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
