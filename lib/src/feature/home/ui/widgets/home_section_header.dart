import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class HomeSectionHeader extends StatelessWidget {
  const HomeSectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onActionTap,
    super.key,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onActionTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Flexible(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 22,
                fontWeight: FontWeight.w400,
                height: 1.2,
              ),
            ),
          ),
          const Gap(12),
          BouncyButton(
            onTap: onActionTap,
            child: Text(
              actionLabel,
              style: const TextStyle(
                color: AppColors.homeActionLink,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.homeActionLink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
