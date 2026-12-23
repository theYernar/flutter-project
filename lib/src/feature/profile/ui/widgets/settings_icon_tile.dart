import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_menu_tile.dart';

class SettingsIconTile extends StatelessWidget {
  const SettingsIconTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.trailingValue,
    this.showChevron = true,
    this.isDestructive = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String? trailingValue;
  final bool showChevron;
  final bool isDestructive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = isDestructive ? AppColors.saleAccent : AppColors.black;

    return Column(
      children: [
        InkWell(
          onTap: () {
            HapticFeedback.selectionClick();
            onTap();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.pagePadding, vertical: 18),
            child: Row(
              children: [
                Icon(icon, size: 22, color: foreground),
                const Gap(14),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.fs16w400.copyWith(color: foreground),
                  ),
                ),
                if (trailingValue != null && trailingValue!.isNotEmpty) ...[
                  const Gap(AppGaps.sm),
                  Text(
                    trailingValue!,
                    style: AppTextStyles.fs15w400.copyWith(color: AppColors.homeActionLink),
                  ),
                ],
                if (showChevron) ...[
                  const Gap(6),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 22,
                    color: AppColors.homeTextPrimary,
                  ),
                ],
              ],
            ),
          ),
        ),
        const ProfileMenuDivider(),
      ],
    );
  }
}
