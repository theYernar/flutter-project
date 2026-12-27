import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/auth/bloc/auth_phone_cubit.dart';

class AuthPasswordTabs extends StatelessWidget {
  const AuthPasswordTabs({required this.selectedTab, required this.onTabSelected, super.key});

  final AuthPasswordTab selectedTab;
  final ValueChanged<AuthPasswordTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Container(
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.homeSearchFill,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        children: [
          Expanded(
            child: _AuthTabPill(
              label: l10n.authTabSignIn,
              isSelected: selectedTab == AuthPasswordTab.login,
              onTap: () => onTabSelected(AuthPasswordTab.login),
            ),
          ),
          Expanded(
            child: _AuthTabPill(
              label: l10n.authTabRegister,
              isSelected: selectedTab == AuthPasswordTab.register,
              onTap: () => onTabSelected(AuthPasswordTab.register),
            ),
          ),
        ],
      ),
    );
  }
}

class _AuthTabPill extends StatelessWidget {
  const _AuthTabPill({required this.label, required this.isSelected, required this.onTap});

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.black : Colors.transparent,
          borderRadius: BorderRadius.circular(100),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: isSelected
              ? AppTextStyles.fs15w500.copyWith(color: Colors.white)
              : AppTextStyles.fs15w400.copyWith(color: AppColors.homeActionLink),
        ),
      ),
    );
  }
}
