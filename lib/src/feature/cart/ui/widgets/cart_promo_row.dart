import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class CartPromoRow extends StatelessWidget {
  const CartPromoRow({required this.onTap, required this.onClearPromo, this.promoCode, super.key});

  final String? promoCode;
  final VoidCallback onTap;
  final VoidCallback onClearPromo;

  @override
  Widget build(BuildContext context) {
    final hasPromo = promoCode != null && promoCode!.isNotEmpty;

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
        ),
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            child: Row(
              children: [
                const Icon(Icons.local_offer_outlined, color: AppColors.homeTextPrimary, size: 20),
                const Gap(12),
                Expanded(
                  child: Text(
                    hasPromo ? promoCode! : context.localized.cartPromoCode,
                    style: TextStyle(
                      color: hasPromo ? AppColors.brandBrown : AppColors.homeTextPrimary,
                      fontSize: 15.5,
                      fontWeight: hasPromo ? FontWeight.w500 : FontWeight.w400,
                    ),
                  ),
                ),
                if (hasPromo)
                  BouncyButton(
                    onTap: onClearPromo,
                    child: const Padding(
                      padding: EdgeInsets.all(4),
                      child: Icon(Icons.close_rounded, color: AppColors.homeActionLink, size: 19),
                    ),
                  )
                else
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.homeActionLink,
                    size: 22,
                  ),
              ],
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
        ),
      ],
    );
  }
}
