import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_greeting_label.dart';

class ProfileGreetingSection extends StatelessWidget {
  const ProfileGreetingSection({required this.userName, this.onEditTap, super.key});

  final String userName;
  final VoidCallback? onEditTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.pagePadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ProfileGreetingLabel(),
          const Gap(AppGaps.xs),
          Row(
            children: [
              Expanded(
                child: Text(
                  userName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.homeTextPrimary,
                    fontSize: 34,
                    fontWeight: FontWeight.w300,
                    height: 1.15,
                  ),
                ),
              ),
              if (onEditTap != null) ...[
                const Gap(AppGaps.sm),
                BouncyButton(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onEditTap!();
                  },
                  child: const SizedBox(
                    width: 40,
                    height: 40,
                    child: Center(
                      child: Icon(Icons.edit_outlined, color: AppColors.homeTextPrimary, size: 22),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
