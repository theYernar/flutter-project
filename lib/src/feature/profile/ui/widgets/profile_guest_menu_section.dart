import 'package:flutter/material.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_menu_tile.dart';

class ProfileGuestMenuSection extends StatelessWidget {
  const ProfileGuestMenuSection({
    required this.onFittingTap,
    required this.onDeliveryAndReturnsTap,
    required this.onContactUsTap,
    this.showFitting = true,
    this.showDeliveryAndReturns = true,
    this.showContactUs = true,
    super.key,
  });

  final VoidCallback onFittingTap;
  final VoidCallback onDeliveryAndReturnsTap;
  final VoidCallback onContactUsTap;
  final bool showFitting;
  final bool showDeliveryAndReturns;
  final bool showContactUs;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    if (!showFitting && !showDeliveryAndReturns && !showContactUs) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        const ProfileMenuDivider(isFullWidth: true),
        if (showFitting) ...[
          ProfileMenuTile(title: l10n.profileBoutiqueFitting, onTap: onFittingTap),
          const ProfileMenuDivider(),
        ],
        if (showDeliveryAndReturns) ...[
          ProfileMenuTile(title: l10n.profileDeliveryAndReturns, onTap: onDeliveryAndReturnsTap),
          const ProfileMenuDivider(),
        ],
        if (showContactUs) ...[
          ProfileMenuTile(title: l10n.profileContactUs, onTap: onContactUsTap),
          const ProfileMenuDivider(),
        ],
      ],
    );
  }
}
