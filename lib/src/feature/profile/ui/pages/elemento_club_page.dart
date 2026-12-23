import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/club_privileges_section.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/club_tier_progress.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_loyalty_card.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_menu_tile.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';

@RoutePage()
class ElementoClubPage extends StatelessWidget {
  const ElementoClubPage({required this.loyalty, super.key});

  final Map<String, dynamic> loyalty;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final currentTier = '${loyalty['tier'] ?? ''}';
    final nextTier = '${loyalty['next_tier'] ?? ''}';
    final progress = (loyalty['tier_progress'] as num? ?? 0).toDouble();
    final remaining = loyalty['next_tier_remaining'] as num? ?? 0;
    final currency = '${loyalty['currency'] ?? '₸'}';
    final cashbackPercent = (loyalty['cashback_percent'] as num? ?? 7).toInt();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              ProfileSubpageHeader(
                title: l10n.clubHeaderTitle,
                onBackTap: () => context.router.maybePop(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(top: 10, bottom: context.viewPadding.bottom + 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProfileLoyaltyCard(loyalty: loyalty, onTap: () {}),
                      const Gap(20),
                      ClubTierProgress(
                        currentTier: currentTier,
                        nextTier: nextTier,
                        progress: progress,
                        remainingAmount: remaining,
                        currency: currency,
                      ),
                      const Gap(26),
                      ClubPrivilegesSection(cashbackPercent: cashbackPercent),
                      const Gap(AppGaps.lg),
                      const ProfileMenuDivider(isFullWidth: true),
                      ProfileMenuTile(
                        title: l10n.clubBonusHistoryTitle,
                        onTap: () => context.router.push(ClubBonusHistoryRoute(loyalty: loyalty)),
                      ),
                      const ProfileMenuDivider(),
                      ProfileMenuTile(
                        title: l10n.clubTiersTitle,
                        onTap: () => context.router.push(ClubTiersRoute(loyalty: loyalty)),
                      ),
                      const ProfileMenuDivider(),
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
