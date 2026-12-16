import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class CatalogCategoryToolbar extends StatelessWidget {
  const CatalogCategoryToolbar({
    required this.totalCount,
    required this.isTwoColumns,
    required this.onColumnModeChanged,
    super.key,
  });

  final int totalCount;
  final bool isTwoColumns;
  final ValueChanged<bool> onColumnModeChanged;

  @override
  Widget build(BuildContext context) {
    const activeColor = AppColors.homeTextPrimary;
    final inactiveColor = AppColors.homeTextSecondary.withValues(alpha: 0.55);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Text(
            context.localized.catalogItemsCount(totalCount),
            style: const TextStyle(
              color: AppColors.homeTextSecondary,
              fontSize: 13.5,
              fontWeight: FontWeight.w400,
            ),
          ),
          const Spacer(),
          BouncyButton(
            onTap: () {
              HapticFeedback.selectionClick();
              onColumnModeChanged(false);
            },
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Container(
                width: 17,
                height: 17,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.5),
                  border: Border.all(color: isTwoColumns ? inactiveColor : activeColor, width: 1.5),
                ),
              ),
            ),
          ),
          const Gap(10),
          BouncyButton(
            onTap: () {
              HapticFeedback.selectionClick();
              onColumnModeChanged(true);
            },
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Assets.icons.catalog.svg(
                width: 20,
                height: 20,
                colorFilter: ColorFilter.mode(
                  isTwoColumns ? activeColor : inactiveColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
