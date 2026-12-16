import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class FavoriteHeader extends StatelessWidget {
  const FavoriteHeader({
    required this.showAction,
    required this.isSelectionMode,
    required this.selectedCount,
    required this.onToggleSelectionMode,
    required this.onRemoveSelected,
    super.key,
  });

  final bool showAction;
  final bool isSelectionMode;
  final int selectedCount;
  final VoidCallback onToggleSelectionMode;
  final VoidCallback onRemoveSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return SizedBox(
      height: 52,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (showAction && isSelectionMode)
              Align(
                alignment: Alignment.centerLeft,
                child: BouncyButton(
                  onTap: onToggleSelectionMode,
                  child: Text(
                    l10n.favoriteCancel,
                    style: const TextStyle(
                      color: AppColors.homeActionLink,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            Text(
              l10n.favoriteTitle,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                letterSpacing: 3.2,
              ),
            ),
            if (showAction)
              Align(
                alignment: Alignment.centerRight,
                child: BouncyButton(
                  onTap: isSelectionMode ? onRemoveSelected : onToggleSelectionMode,
                  child: Text(
                    isSelectionMode
                        ? (selectedCount > 0
                              ? l10n.favoriteDeleteCount(selectedCount)
                              : l10n.favoriteCancel)
                        : l10n.favoriteSelect,
                    style: TextStyle(
                      color: isSelectionMode && selectedCount > 0
                          ? AppColors.saleAccent
                          : AppColors.brandBrown,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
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
