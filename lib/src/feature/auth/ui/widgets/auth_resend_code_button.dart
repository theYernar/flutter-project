import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class AuthResendCodeButton extends StatelessWidget {
  const AuthResendCodeButton({
    required this.canResend,
    required this.formattedCountdown,
    required this.onResendTap,
    super.key,
  });

  final bool canResend;
  final String formattedCountdown;
  final VoidCallback onResendTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    if (!canResend) {
      return Center(
        child: Text(
          l10n.authResendCountdown(formattedCountdown),
          textAlign: TextAlign.center,
          style: AppTextStyles.fs15w400.copyWith(
            color: AppColors.homeTextSecondary,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      );
    }

    return Center(
      child: BouncyButton(
        onTap: () {
          HapticFeedback.selectionClick();
          onResendTap();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Text(
            l10n.authResendAction,
            textAlign: TextAlign.center,
            style: AppTextStyles.fs15w400.copyWith(
              color: AppColors.black,
              decoration: TextDecoration.underline,
              decorationColor: AppColors.black,
            ),
          ),
        ),
      ),
    );
  }
}
