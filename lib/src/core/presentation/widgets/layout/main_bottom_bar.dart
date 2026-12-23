import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/layout/bottom_bar_center_button.dart';
import 'package:sartoria/src/core/presentation/widgets/layout/bottom_bar_tab_item.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class MainBottomBar extends StatelessWidget {
  const MainBottomBar({required this.tabsRouter, this.cartItemCount = 0, super.key});

  final TabsRouter tabsRouter;
  final int cartItemCount;

  static const double _centerButtonOverflow = 14;
  static const BorderRadius _barBorderRadius = BorderRadius.vertical(top: Radius.circular(26));

  @override
  Widget build(BuildContext context) {
    final activeIndex = tabsRouter.activeIndex;
    final l10n = context.localized;

    return Stack(
      alignment: Alignment.topCenter,
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: _centerButtonOverflow),
          child: ClipRRect(
            borderRadius: _barBorderRadius,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 28, sigmaY: 28),
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  color: AppColors.bottomBarBg,
                  border: Border(top: BorderSide(color: AppColors.bottomBarBorder)),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 10,
                    bottom: context.viewPadding.bottom > 0 ? context.viewPadding.bottom - 6 : 12,
                    left: 12,
                    right: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: BottomBarTabItem(
                          icon: Assets.icons.catalog,
                          label: l10n.navCatalog,
                          isActive: activeIndex == 0,
                          onTap: () => tabsRouter.setActiveIndex(0),
                        ),
                      ),
                      Expanded(
                        child: BottomBarTabItem(
                          icon: Assets.icons.selection,
                          label: l10n.navSelection,
                          isActive: activeIndex == 1,
                          onTap: () => tabsRouter.setActiveIndex(1),
                        ),
                      ),
                      const SizedBox(width: 72),
                      Expanded(
                        child: BottomBarTabItem(
                          icon: Assets.icons.favorite,
                          label: l10n.navFavorite,
                          isActive: activeIndex == 3,
                          onTap: () => tabsRouter.setActiveIndex(3),
                        ),
                      ),
                      Expanded(
                        child: BottomBarTabItem(
                          icon: Assets.icons.cart,
                          label: l10n.navCart,
                          isActive: activeIndex == 4,
                          badgeCount: cartItemCount,
                          onTap: () => tabsRouter.setActiveIndex(4),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          child: BottomBarCenterButton(
            isActive: activeIndex == 2,
            onTap: () => tabsRouter.setActiveIndex(2),
          ),
        ),
      ],
    );
  }
}
