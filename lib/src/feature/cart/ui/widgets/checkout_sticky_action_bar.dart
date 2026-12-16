import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class CheckoutStickyActionBar extends StatelessWidget {
  const CheckoutStickyActionBar({
    required this.label,
    required this.onTap,
    this.isEnabled = true,
    super.key,
  });

  final String label;
  final VoidCallback onTap;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.homeBg,
        border: Border(top: BorderSide(color: AppColors.profileDivider)),
      ),
      padding: EdgeInsets.fromLTRB(16, 12, 16, context.viewPadding.bottom + 14),
      child: BouncyButton(
        onTap: () {
          if (!isEnabled) return;
          HapticFeedback.mediumImpact();
          onTap();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: double.infinity,
          height: 54,
          decoration: BoxDecoration(
            color: isEnabled ? AppColors.black : const Color(0xFFE0DDD8),
            borderRadius: BorderRadius.circular(100),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              color: isEnabled ? Colors.white : AppColors.homeTextSecondary,
              fontSize: 15.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
