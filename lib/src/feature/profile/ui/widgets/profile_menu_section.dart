import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class ProfileMenuSection extends StatelessWidget {
  const ProfileMenuSection({
    required this.isStylistOnline,
    required this.onStylistTap,
    required this.onFittingTap,
    super.key,
  });

  final bool isStylistOnline;
  final VoidCallback onStylistTap;
  final VoidCallback onFittingTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Column(
      children: [
        const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
        _ProfileMenuTile(
          title: l10n.profilePersonalStylist,
          trailing: Text(
            isStylistOnline ? l10n.profileOnline : l10n.profileOffline,
            style: const TextStyle(
              color: AppColors.brandBrown,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          onTap: onStylistTap,
        ),
        const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
        _ProfileMenuTile(
          title: l10n.profileBoutiqueFitting,
          trailing: const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.homeTextPrimary,
            size: 22,
          ),
          onTap: onFittingTap,
        ),
        const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
      ],
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  const _ProfileMenuTile({required this.title, required this.trailing, required this.onTap});

  final String title;
  final Widget trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                title,
                style: const TextStyle(
                  color: AppColors.homeTextPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            const Gap(12),
            trailing,
          ],
        ),
      ),
    );
  }
}
