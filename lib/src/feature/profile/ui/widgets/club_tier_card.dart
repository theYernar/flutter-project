import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class ClubTierCard extends StatelessWidget {
  const ClubTierCard({
    required this.name,
    required this.description,
    required this.isCurrent,
    super.key,
  });

  final String name;
  final String description;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isCurrent ? AppColors.homeSearchFill : AppColors.homeBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isCurrent ? AppColors.brandBrown : AppColors.profileCardBorder,
          width: isCurrent ? 1.2 : 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(name, style: AppTextStyles.fs20w400.copyWith(color: AppColors.black)),
              ),
              if (isCurrent) ...[
                const Gap(AppGaps.sm),
                Text(
                  context.localized.clubYourTierBadge,
                  style: AppTextStyles.fs14w500.copyWith(color: AppColors.brandBrown),
                ),
              ],
            ],
          ),
          if (description.isNotEmpty) ...[
            const Gap(6),
            Text(
              description,
              style: AppTextStyles.fs14w400.copyWith(
                color: AppColors.homeTextSecondary,
                height: 1.4,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
