import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class ProfileSubpageHeader extends StatelessWidget {
  const ProfileSubpageHeader({required this.title, this.onBackTap, super.key});

  final String title;
  final VoidCallback? onBackTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (onBackTap != null)
              Align(
                alignment: Alignment.centerLeft,
                child: BouncyButton(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onBackTap!();
                  },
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48),
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.homeTextPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 3.0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
