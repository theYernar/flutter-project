import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class ProductStickyCartBar extends StatelessWidget {
  const ProductStickyCartBar({
    required this.price,
    required this.currency,
    required this.onAddToCartTap,
    this.isLoading = false,
    super.key,
  });

  final num price;
  final String currency;
  final VoidCallback onAddToCartTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return BouncyButton(
      onTap: () {
        if (isLoading) return;
        HapticFeedback.mediumImpact();
        onAddToCartTap();
      },
      child: Container(
        width: double.infinity,
        height: 54,
        decoration: BoxDecoration(
          color: AppColors.black,
          borderRadius: BorderRadius.circular(100),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.22),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: isLoading
            ? const CupertinoActivityIndicator(color: Colors.white)
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Assets.icons.cart.svg(
                    width: 20,
                    height: 20,
                    colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                  ),
                  const Gap(10),
                  Text(
                    '${l10n.productAddToCart} · ${price.thousandFormat()} $currency',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
