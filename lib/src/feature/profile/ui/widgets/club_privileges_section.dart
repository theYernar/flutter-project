import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_menu_tile.dart';

class ClubPrivilegesSection extends StatelessWidget {
  const ClubPrivilegesSection({required this.cashbackPercent, super.key});

  final int cashbackPercent;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.pagePadding),
          child: Text(
            l10n.clubPrivilegesTitle,
            style: AppTextStyles.fs17w500.copyWith(color: AppColors.black),
          ),
        ),
        const Gap(AppGaps.sm),
        _ClubPrivilegeRow(
          icon: Icons.card_giftcard_outlined,
          label: l10n.clubPrivilegeCashback(cashbackPercent),
        ),
        const ProfileMenuDivider(),
        _ClubPrivilegeRow(
          icon: Icons.chat_bubble_outline_rounded,
          label: l10n.profilePersonalStylist,
        ),
        const ProfileMenuDivider(),
        _ClubPrivilegeRow(icon: Icons.schedule_outlined, label: l10n.clubPrivilegeEarlySale),
        const ProfileMenuDivider(),
      ],
    );
  }
}

class _ClubPrivilegeRow extends StatelessWidget {
  const _ClubPrivilegeRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.pagePadding, vertical: 16),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.black),
          const Gap(14),
          Expanded(
            child: Text(label, style: AppTextStyles.fs16w400.copyWith(color: AppColors.black)),
          ),
        ],
      ),
    );
  }
}
