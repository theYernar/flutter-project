import 'package:flutter/material.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_menu_tile.dart';

class ProfileGuestMenuSection extends StatelessWidget {
  const ProfileGuestMenuSection({
    required this.onFittingTap,
    required this.onDeliveryAndReturnsTap,
    required this.onContactUsTap,
    super.key,
  });

  final VoidCallback onFittingTap;
  final VoidCallback onDeliveryAndReturnsTap;
  final VoidCallback onContactUsTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Column(
      children: [
        const ProfileMenuDivider(isFullWidth: true),
        ProfileMenuTile(title: l10n.profileBoutiqueFitting, onTap: onFittingTap),
        const ProfileMenuDivider(),
        ProfileMenuTile(title: l10n.profileDeliveryAndReturns, onTap: onDeliveryAndReturnsTap),
        const ProfileMenuDivider(),
        ProfileMenuTile(title: l10n.profileContactUs, onTap: onContactUsTap),
        const ProfileMenuDivider(),
      ],
    );
  }
}
