import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class CartHeader extends StatelessWidget {
  const CartHeader({required this.totalQuantity, super.key});

  final int totalQuantity;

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
            Text(
              l10n.cartTitle,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                letterSpacing: 3.2,
              ),
            ),
            if (totalQuantity > 0)
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  l10n.cartItemsBadge(totalQuantity),
                  style: const TextStyle(
                    color: AppColors.homeActionLink,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
