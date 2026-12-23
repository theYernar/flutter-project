import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class ProfileAddressCard extends StatelessWidget {
  const ProfileAddressCard({required this.address, required this.onRemoveTap, super.key});

  final Map<String, dynamic> address;
  final VoidCallback onRemoveTap;

  @override
  Widget build(BuildContext context) {
    final label = '${address['label'] ?? ''}';
    final formatted = '${address['formatted'] ?? address['street'] ?? ''}';
    final comment = '${address['comment'] ?? ''}';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.homeBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.profileCardBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(Icons.location_on_outlined, size: 20, color: AppColors.brandBrown),
          ),
          const Gap(AppGaps.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (label.isNotEmpty) ...[
                  Text(label, style: AppTextStyles.fs13w500.copyWith(color: AppColors.brandBrown)),
                  const Gap(3),
                ],
                Text(
                  formatted,
                  style: AppTextStyles.fs15w400.copyWith(color: AppColors.black, height: 1.35),
                ),
                if (comment.isNotEmpty) ...[
                  const Gap(4),
                  Text(
                    comment,
                    style: AppTextStyles.fs13w400.copyWith(color: AppColors.homeTextSecondary),
                  ),
                ],
              ],
            ),
          ),
          const Gap(AppGaps.sm),
          BouncyButton(
            onTap: () {
              HapticFeedback.selectionClick();
              onRemoveTap();
            },
            child: const SizedBox(
              width: 32,
              height: 32,
              child: Center(
                child: Icon(
                  Icons.delete_outline_rounded,
                  size: 20,
                  color: AppColors.homeTextSecondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
