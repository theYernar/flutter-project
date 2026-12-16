import 'package:flutter/material.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class CatalogHeader extends StatelessWidget {
  const CatalogHeader({required this.onSearchTap, super.key});

  final VoidCallback onSearchTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text(
              context.localized.catalogTitle,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                letterSpacing: 3.2,
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: BouncyButton(
                onTap: onSearchTap,
                child: SizedBox(
                  width: 40,
                  height: 40,
                  child: Center(
                    child: Assets.icons.search.svg(
                      width: 22,
                      height: 22,
                      colorFilter: const ColorFilter.mode(
                        AppColors.homeTextPrimary,
                        BlendMode.srcIn,
                      ),
                    ),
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
