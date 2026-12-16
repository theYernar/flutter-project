import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class SelectionProductRow extends StatelessWidget {
  const SelectionProductRow({
    required this.title,
    required this.price,
    required this.currency,
    required this.selectedSize,
    required this.isInCart,
    required this.onProductTap,
    required this.onAddToCartTap,
    super.key,
  });

  final String title;
  final num price;
  final String currency;
  final String selectedSize;
  final bool isInCart;
  final VoidCallback onProductTap;
  final VoidCallback onAddToCartTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: onProductTap,
            behavior: HitTestBehavior.opaque,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.homeTextPrimary,
                    fontSize: 16.5,
                    fontWeight: FontWeight.w400,
                    height: 1.25,
                  ),
                ),
                const Gap(4),
                Text(
                  '${price.thousandFormat()} $currency',
                  style: const TextStyle(
                    color: AppColors.homeTextPrimary,
                    fontSize: 16.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
        const Gap(12),
        BouncyButton(
          onTap: () {
            HapticFeedback.mediumImpact();
            onAddToCartTap();
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            height: 46,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
              color: isInCart ? AppColors.homeBg : AppColors.black,
              borderRadius: BorderRadius.circular(100),
              border: isInCart ? Border.all(color: AppColors.homeTextPrimary, width: 1.2) : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isInCart)
                  const Icon(Icons.check_rounded, size: 17, color: AppColors.homeTextPrimary)
                else
                  Assets.icons.cart.svg(
                    width: 17,
                    height: 17,
                    colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                  ),
                const Gap(8),
                Text(
                  isInCart
                      ? l10n.selectionInCartWithSize(selectedSize)
                      : l10n.selectionAddToCartWithSize(selectedSize),
                  style: TextStyle(
                    color: isInCart ? AppColors.homeTextPrimary : Colors.white,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
