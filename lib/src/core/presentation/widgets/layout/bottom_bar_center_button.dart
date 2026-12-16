import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class BottomBarCenterButton extends StatelessWidget {
  const BottomBarCenterButton({required this.isActive, required this.onTap, super.key});

  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BouncyButton(
      onTap: () {
        HapticFeedback.mediumImpact();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 62,
        height: 62,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.brandBrownShadow,
              blurRadius: isActive ? 20 : 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Assets.icons.eLogo.svg(width: 62, height: 62),
      ),
    );
  }
}
