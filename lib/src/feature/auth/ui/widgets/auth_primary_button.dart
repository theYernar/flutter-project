import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class AuthPrimaryButton extends StatelessWidget {
  const AuthPrimaryButton({
    required this.label,
    required this.onTap,
    this.isLoading = false,
    super.key,
  });

  final String label;
  final VoidCallback onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return BouncyButton(
      onTap: () {
        if (isLoading) return;
        HapticFeedback.mediumImpact();
        onTap();
      },
      child: Container(
        width: double.infinity,
        height: 54,
        decoration: BoxDecoration(color: AppColors.black, borderRadius: BorderRadius.circular(100)),
        alignment: Alignment.center,
        child: isLoading
            ? const CupertinoActivityIndicator(color: Colors.white)
            : Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.fs16w500.copyWith(color: Colors.white),
              ),
      ),
    );
  }
}
