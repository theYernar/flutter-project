import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class CheckoutInfoRow extends StatelessWidget {
  const CheckoutInfoRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Row(
              children: [
                Icon(icon, size: 20, color: AppColors.homeTextPrimary),
                const Gap(14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.homeTextPrimary,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const Gap(3),
                      Text(
                        subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.homeTextSecondary,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(8),
                const Icon(Icons.chevron_right_rounded, color: AppColors.homeActionLink, size: 22),
              ],
            ),
          ),
        ),
        const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
      ],
    );
  }
}
