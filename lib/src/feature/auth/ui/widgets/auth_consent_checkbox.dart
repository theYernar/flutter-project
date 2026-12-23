import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class AuthConsentCheckbox extends StatefulWidget {
  const AuthConsentCheckbox({
    required this.isChecked,
    required this.hasError,
    required this.onToggle,
    required this.onTermsTap,
    required this.onPrivacyTap,
    super.key,
  });

  final bool isChecked;
  final bool hasError;
  final VoidCallback onToggle;
  final VoidCallback onTermsTap;
  final VoidCallback onPrivacyTap;

  @override
  State<AuthConsentCheckbox> createState() => _AuthConsentCheckboxState();
}

class _AuthConsentCheckboxState extends State<AuthConsentCheckbox> {
  late final TapGestureRecognizer _termsRecognizer;
  late final TapGestureRecognizer _privacyRecognizer;

  @override
  void initState() {
    super.initState();
    _termsRecognizer = TapGestureRecognizer()..onTap = widget.onTermsTap;
    _privacyRecognizer = TapGestureRecognizer()..onTap = widget.onPrivacyTap;
  }

  @override
  void didUpdateWidget(AuthConsentCheckbox oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.onTermsTap != widget.onTermsTap) {
      _termsRecognizer.onTap = widget.onTermsTap;
    }
    if (oldWidget.onPrivacyTap != widget.onPrivacyTap) {
      _privacyRecognizer.onTap = widget.onPrivacyTap;
    }
  }

  @override
  void dispose() {
    _termsRecognizer.dispose();
    _privacyRecognizer.dispose();
    super.dispose();
  }

  void _handleToggle() {
    HapticFeedback.selectionClick();
    widget.onToggle();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final borderColor = widget.isChecked
        ? AppColors.black
        : widget.hasError
        ? AppColors.saleAccent
        : AppColors.authInputBorder;
    final borderWidth = widget.isChecked || widget.hasError ? 1.5 : 1.2;

    final mutedStyle = AppTextStyles.fs14w400.copyWith(
      color: AppColors.homeTextSecondary,
      height: 1.45,
    );
    final linkStyle = AppTextStyles.fs14w400.copyWith(
      color: AppColors.black,
      height: 1.45,
      decoration: TextDecoration.underline,
      decorationColor: AppColors.black,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: _handleToggle,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.only(top: 1, right: AppGaps.md),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 140),
              width: AppSizes.checkbox,
              height: AppSizes.checkbox,
              decoration: BoxDecoration(
                color: widget.isChecked ? AppColors.black : AppColors.homeBg,
                borderRadius: BorderRadius.circular(7),
                border: Border.all(color: borderColor, width: borderWidth),
              ),
              alignment: Alignment.center,
              child: widget.isChecked
                  ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
                  : null,
            ),
          ),
        ),
        Expanded(
          child: Text.rich(
            TextSpan(
              style: mutedStyle,
              children: [
                TextSpan(text: l10n.authConsentPrefix),
                TextSpan(
                  text: l10n.authConsentTerms,
                  style: linkStyle,
                  recognizer: _termsRecognizer,
                ),
                TextSpan(text: l10n.authConsentAnd),
                TextSpan(
                  text: l10n.authConsentPrivacy,
                  style: linkStyle,
                  recognizer: _privacyRecognizer,
                ),
                if (l10n.authConsentSuffix.isNotEmpty) TextSpan(text: l10n.authConsentSuffix),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
