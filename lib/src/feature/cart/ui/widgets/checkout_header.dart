import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class CheckoutHeader extends StatelessWidget {
  const CheckoutHeader({required this.onBackTap, this.title, super.key});

  final VoidCallback onBackTap;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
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
                      Icons.chevron_left_rounded,
                      color: AppColors.homeTextPrimary,
                      size: 28,
                    ),
                  ),
                ),
              ),
            ),
            Text(
              title ?? context.localized.checkoutTitle,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                letterSpacing: 3.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
