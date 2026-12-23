import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class AuthStepHeading extends StatelessWidget {
  const AuthStepHeading({required this.title, required this.subtitle, super.key});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.fs28w500.copyWith(
            color: AppColors.black,
            height: 1.18,
            letterSpacing: -0.3,
          ),
        ),
        const Gap(AppGaps.sm),
        Text(
          subtitle,
          style: AppTextStyles.fs15w400.copyWith(color: AppColors.homeTextSecondary, height: 1.4),
        ),
      ],
    );
  }
}
