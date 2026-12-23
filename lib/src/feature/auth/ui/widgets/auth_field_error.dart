import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class AuthFieldError extends StatelessWidget {
  const AuthFieldError({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.error_outline_rounded, size: 17, color: AppColors.saleAccent),
        const Gap(AppGaps.sm),
        Expanded(
          child: Text(
            message,
            style: AppTextStyles.fs13w400.copyWith(color: AppColors.saleAccent, height: 1.35),
          ),
        ),
      ],
    );
  }
}
