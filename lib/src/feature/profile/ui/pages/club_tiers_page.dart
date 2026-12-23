import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/club_tier_card.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';

@RoutePage()
class ClubTiersPage extends StatelessWidget {
  const ClubTiersPage({required this.loyalty, super.key});

  final Map<String, dynamic> loyalty;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final period = '${loyalty['period'] ?? ''}';
    final resolvedPeriod = period.isNotEmpty ? period : l10n.clubTiersDefaultPeriod;
    final tiers = (loyalty['tiers'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              ProfileSubpageHeader(
                title: l10n.clubTiersHeaderTitle,
                onBackTap: () => context.router.maybePop(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    AppSizes.pagePadding,
                    12,
                    AppSizes.pagePadding,
                    context.viewPadding.bottom + 24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.clubTiersSubtitle(resolvedPeriod),
                        style: AppTextStyles.fs15w400.copyWith(
                          color: AppColors.homeTextSecondary,
                          height: 1.4,
                        ),
                      ),
                      const Gap(18),
                      for (var i = 0; i < tiers.length; i++) ...[
                        if (i > 0) const Gap(AppGaps.md),
                        ClubTierCard(
                          name: '${tiers[i]['name'] ?? ''}',
                          description: '${tiers[i]['description'] ?? ''}',
                          isCurrent: tiers[i]['is_current'] == true,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
