import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class SelectionHeader extends StatelessWidget {
  const SelectionHeader({this.showRetakeAction = false, this.onRetakeTap, super.key});

  final bool showRetakeAction;
  final VoidCallback? onRetakeTap;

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
              context.localized.selectionTitle,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                letterSpacing: 3.2,
              ),
            ),
            if (showRetakeAction && onRetakeTap != null)
              Align(
                alignment: Alignment.centerRight,
                child: BouncyButton(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onRetakeTap!();
                  },
                  child: const SizedBox(
                    width: 40,
                    height: 40,
                    child: Center(
                      child: Icon(
                        Icons.cameraswitch_outlined,
                        color: AppColors.homeTextPrimary,
                        size: 22,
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
