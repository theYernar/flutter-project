import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class ProfileGreetingSection extends StatelessWidget {
  const ProfileGreetingSection({required this.userName, super.key});

  final String userName;

  String _greetingText(BuildContext context) {
    final hour = DateTime.now().hour;
    final l10n = context.localized;
    if (hour >= 5 && hour < 12) return l10n.profileGreetingMorning;
    if (hour >= 12 && hour < 18) return l10n.profileGreetingAfternoon;
    return l10n.profileGreetingEvening;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _greetingText(context),
            style: const TextStyle(
              color: AppColors.homeActionLink,
              fontSize: 14,
              fontWeight: FontWeight.w400,
              height: 1.25,
            ),
          ),
          const Gap(4),
          Text(
            userName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.homeTextPrimary,
              fontSize: 34,
              fontWeight: FontWeight.w300,
              height: 1.15,
            ),
          ),
        ],
      ),
    );
  }
}
