import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/profile/bloc/club_bonus_history_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/club_bonus_transaction_tile.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_status_result_view.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';

@RoutePage()
class ClubBonusHistoryPage extends StatelessWidget {
  const ClubBonusHistoryPage({required this.loyalty, super.key});

  final Map<String, dynamic> loyalty;

  @override
  Widget build(BuildContext context) {
    final initial = loyalty['transactions'] is List
        ? (loyalty['transactions'] as List<dynamic>).whereType<Map<String, dynamic>>().toList()
        : null;

    return BlocProvider(
      create: (context) {
        final cubit = ClubBonusHistoryCubit(
          repository: context.repository.profileRepository,
          initialTransactions: initial,
        );
        if (initial == null) {
          cubit.loadHistory();
        }
        return cubit;
      },
      child: _ClubBonusHistoryContent(loyalty: loyalty),
    );
  }
}

class _ClubBonusHistoryContent extends StatelessWidget {
  const _ClubBonusHistoryContent({required this.loyalty});

  final Map<String, dynamic> loyalty;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final bonuses = loyalty['bonuses'] as num? ?? 0;
    final expiringBonuses = loyalty['expiring_bonuses'] as num? ?? 0;
    final expiringDate = '${loyalty['expiring_date'] ?? ''}';

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              ProfileSubpageHeader(
                title: l10n.clubBonusHistoryHeaderTitle,
                onBackTap: () => context.router.maybePop(),
              ),
              Expanded(
                child: BlocBuilder<ClubBonusHistoryCubit, ClubBonusHistoryState>(
                  builder: (context, state) {
                    if (!state.hasLoaded && state.isLoading) {
                      return const Center(child: CupertinoActivityIndicator());
                    }

                    final transactions = state.transactions;
                    if (transactions.isEmpty) {
                      return ProfileStatusResultView(
                        icon: Icons.card_giftcard_outlined,
                        title: l10n.clubHistoryEmptyTitle,
                        subtitle: l10n.clubHistoryEmptySubtitle,
                        actionLabel: l10n.profileGoToCatalog,
                        onActionTap: () => context.router.navigate(
                          const LauncherRoute(children: [CatalogRoute()]),
                        ),
                      );
                    }

                    return SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(
                        AppSizes.pagePadding,
                        10,
                        AppSizes.pagePadding,
                        context.viewPadding.bottom + 24,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            bonuses.thousandFormat(),
                            style: const TextStyle(
                              color: AppColors.black,
                              fontSize: 40,
                              fontWeight: FontWeight.w300,
                              height: 1.1,
                            ),
                          ),
                          if (expiringBonuses > 0 && expiringDate.isNotEmpty) ...[
                            const Gap(AppGaps.xs),
                            Text(
                              l10n.clubBonusesExpiring(
                                expiringBonuses.thousandFormat(),
                                expiringDate,
                              ),
                              style: AppTextStyles.fs14w400.copyWith(
                                color: AppColors.homeTextSecondary,
                              ),
                            ),
                          ],
                          const Gap(20),
                          for (final tx in transactions)
                            ClubBonusTransactionTile(
                              title: '${tx['title'] ?? ''}',
                              date: '${tx['date'] ?? ''}',
                              amount: tx['amount'] as num? ?? 0,
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
