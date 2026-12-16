import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/app_primary_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class HomeFailureView extends StatelessWidget {
  const HomeFailureView({required this.message, required this.onRetry, super.key});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.homeTextPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Gap(16),
              AppPrimaryButton(label: context.localized.commonRetry, onPressed: onRetry),
            ],
          ),
        ),
      ),
    );
  }
}
