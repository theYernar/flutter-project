import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class OrderSuccessHeader extends StatelessWidget {
  const OrderSuccessHeader({required this.onCloseTap, super.key});

  final VoidCallback onCloseTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text(
              context.localized.orderSuccessTitle,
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
                onTap: onCloseTap,
                child: const SizedBox(
                  width: 40,
                  height: 40,
                  child: Center(
                    child: Icon(Icons.close_rounded, color: AppColors.homeTextPrimary, size: 24),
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
