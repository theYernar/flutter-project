import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class ProfileGreetingLabel extends StatelessWidget {
  const ProfileGreetingLabel({super.key});

  String _greetingText(BuildContext context) {
    final hour = DateTime.now().hour;
    final l10n = context.localized;
    if (hour >= 5 && hour < 12) return l10n.profileGreetingMorning;
    if (hour >= 12 && hour < 18) return l10n.profileGreetingAfternoon;
    return l10n.profileGreetingEvening;
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _greetingText(context),
      style: AppTextStyles.fs14w400.copyWith(color: AppColors.homeActionLink, height: 1.25),
    );
  }
}
