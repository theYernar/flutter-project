import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class ProfileSavedBanner extends StatelessWidget {
  const ProfileSavedBanner({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSizes.pagePadding, 0, AppSizes.pagePadding, 12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(color: AppColors.black, borderRadius: BorderRadius.circular(14)),
        child: Row(
          children: [
            const Icon(Icons.check_circle_outline_rounded, size: 20, color: Colors.white),
            const Gap(10),
            Expanded(
              child: Text(message, style: AppTextStyles.fs15w400.copyWith(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
