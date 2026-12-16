import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class CatalogCategoryHeader extends StatelessWidget {
  const CatalogCategoryHeader({
    required this.title,
    required this.onBackTap,
    required this.onFilterTap,
    super.key,
  });

  final String title;
  final VoidCallback onBackTap;
  final VoidCallback onFilterTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: BouncyButton(
                onTap: onBackTap,
                child: const SizedBox(
                  width: 40,
                  height: 40,
                  child: Center(
                    child: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: AppColors.homeTextPrimary,
                      size: 19,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48),
              child: Text(
                title.toUpperCase(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.homeTextPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 3.2,
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: BouncyButton(
                onTap: onFilterTap,
                child: const SizedBox(
                  width: 40,
                  height: 40,
                  child: Center(
                    child: Icon(Icons.tune_rounded, color: AppColors.homeTextPrimary, size: 22),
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
