import 'package:flutter/material.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class FavoriteEmptyView extends StatelessWidget {
  const FavoriteEmptyView({required this.onGoToCatalog, super.key});

  final VoidCallback onGoToCatalog;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Center(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(32, 0, 32, 96),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: const BoxDecoration(
                color: AppColors.homeSearchFill,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Assets.icons.favorite.svg(
                width: 34,
                height: 34,
                colorFilter: const ColorFilter.mode(AppColors.brandBrown, BlendMode.srcIn),
              ),
            ),
            const Gap(20),
            Text(
              l10n.favoriteEmptyTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 24,
                fontWeight: FontWeight.w300,
                height: 1.2,
              ),
            ),
            const Gap(10),
            Text(
              l10n.favoriteEmptySubtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.homeTextSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 1.45,
              ),
            ),
            const Gap(24),
            BouncyButton(
              onTap: onGoToCatalog,
              child: Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 32),
                decoration: BoxDecoration(
                  color: AppColors.black,
                  borderRadius: BorderRadius.circular(100),
                ),
                alignment: Alignment.center,
                child: Text(
                  l10n.favoriteGoToCatalog,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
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
