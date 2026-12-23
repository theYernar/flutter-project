import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_menu_tile.dart';

class ProfileMenuSection extends StatelessWidget {
  const ProfileMenuSection({
    required this.isStylistOnline,
    required this.onStylistTap,
    required this.onFittingTap,
    required this.onAddressesAndPaymentTap,
    required this.onReturnsTap,
    super.key,
  });

  final bool isStylistOnline;
  final VoidCallback onStylistTap;
  final VoidCallback onFittingTap;
  final VoidCallback onAddressesAndPaymentTap;
  final VoidCallback onReturnsTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Column(
      children: [
        const ProfileMenuDivider(isFullWidth: true),
        ProfileMenuTile(
          title: l10n.profilePersonalStylist,
          trailing: Text(
            isStylistOnline ? l10n.profileOnline : l10n.profileOffline,
            style: AppTextStyles.fs14w400.copyWith(color: AppColors.brandBrown),
          ),
          onTap: onStylistTap,
        ),
        const ProfileMenuDivider(),
        ProfileMenuTile(title: l10n.profileBoutiqueFitting, onTap: onFittingTap),
        const ProfileMenuDivider(),
        ProfileMenuTile(title: l10n.profileAddressesAndPayment, onTap: onAddressesAndPaymentTap),
        const ProfileMenuDivider(),
        ProfileMenuTile(title: l10n.profileReturns, onTap: onReturnsTap),
        const ProfileMenuDivider(),
      ],
    );
  }
}
