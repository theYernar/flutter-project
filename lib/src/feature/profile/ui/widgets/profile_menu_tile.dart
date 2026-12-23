import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class ProfileMenuTile extends StatelessWidget {
  const ProfileMenuTile({required this.title, required this.onTap, this.trailing, super.key});

  final String title;
  final Widget? trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.pagePadding, vertical: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                title,
                style: AppTextStyles.fs16w400.copyWith(color: AppColors.homeTextPrimary),
              ),
            ),
            const Gap(AppGaps.md),
            trailing ??
                const Icon(Icons.chevron_right_rounded, color: AppColors.homeTextPrimary, size: 22),
          ],
        ),
      ),
    );
  }
}

class ProfileMenuDivider extends StatelessWidget {
  const ProfileMenuDivider({this.isFullWidth = false, super.key});

  final bool isFullWidth;

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      indent: isFullWidth ? 0 : AppSizes.pagePadding,
      endIndent: isFullWidth ? 0 : AppSizes.pagePadding,
      color: AppColors.profileDivider,
    );
  }
}
