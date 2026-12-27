import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class ProfileStickyPillButton extends StatelessWidget {
  const ProfileStickyPillButton({
    required this.label,
    required this.onTap,
    this.isEnabled = true,
    this.isLoading = false,
    this.enabledFillColor,
    super.key,
  });

  final String label;
  final VoidCallback onTap;
  final bool isEnabled;
  final bool isLoading;
  final Color? enabledFillColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.homeBg,
        border: Border(top: BorderSide(color: AppColors.profileDivider)),
      ),
      padding: EdgeInsets.fromLTRB(
        AppSizes.pagePadding,
        12,
        AppSizes.pagePadding,
        context.viewPadding.bottom + 14,
      ),
      child: BouncyButton(
        onTap: () {
          if (!isEnabled || isLoading) return;
          HapticFeedback.mediumImpact();
          onTap();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: double.infinity,
          height: 54,
          decoration: BoxDecoration(
            color: (isEnabled || isLoading)
                ? (enabledFillColor ?? AppColors.black)
                : const Color(0xFFE0DDD8),
            borderRadius: BorderRadius.circular(100),
          ),
          alignment: Alignment.center,
          child: isLoading
              ? const CupertinoActivityIndicator(color: Colors.white)
              : Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.fs16w500.copyWith(
                    color: isEnabled ? Colors.white : AppColors.homeTextSecondary,
                  ),
                ),
        ),
      ),
    );
  }
}
