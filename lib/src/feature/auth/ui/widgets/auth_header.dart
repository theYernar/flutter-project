import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

enum AuthHeaderLeading { close, back }

class AuthHeader extends StatelessWidget {
  const AuthHeader({required this.leading, required this.onLeadingTap, super.key});

  final AuthHeaderLeading leading;
  final VoidCallback onLeadingTap;

  @override
  Widget build(BuildContext context) {
    final icon = switch (leading) {
      AuthHeaderLeading.close => Icons.close_rounded,
      AuthHeaderLeading.back => Icons.arrow_back_rounded,
    };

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
                onTap: () {
                  HapticFeedback.selectionClick();
                  onLeadingTap();
                },
                child: SizedBox(
                  width: 40,
                  height: 40,
                  child: Center(
                    child: Icon(
                      icon,
                      color: AppColors.black,
                      size: leading == AuthHeaderLeading.close ? 24 : 22,
                    ),
                  ),
                ),
              ),
            ),
            Assets.images.svg.elemento.svg(
              height: 20,
              colorFilter: const ColorFilter.mode(AppColors.black, BlendMode.srcIn),
            ),
          ],
        ),
      ),
    );
  }
}
