import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/app_primary_button.dart';
import 'package:sartoria/src/core/presentation/widgets/indicators/smart_refresh.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/profile/bloc/profile_orders_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_order_list_card.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_orders_empty_view.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_orders_tabs.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';

@RoutePage()
class ProfileOrdersPage extends StatelessWidget {
  const ProfileOrdersPage({this.initialOrders, super.key});

  final List<Map<String, dynamic>>? initialOrders;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = ProfileOrdersCubit(
          repository: context.repository.profileRepository,
          initialOrders: initialOrders,
        );
        if (initialOrders == null) {
          cubit.loadOrders();
        }
        return cubit;
      },
      child: const _ProfileOrdersContent(),
    );
  }
}

class _ProfileOrdersContent extends StatelessWidget {
  const _ProfileOrdersContent();

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: BlocBuilder<ProfileOrdersCubit, ProfileOrdersState>(
            builder: (context, state) {
              final cubit = context.read<ProfileOrdersCubit>();
              final visibleOrders = state.visibleOrders;

              return Column(
                children: [
                  ProfileSubpageHeader(
                    title: l10n.ordersPageTitle,
                    onBackTap: () => context.router.maybePop(),
                  ),
                  const Gap(AppGaps.sm),
                  ProfileOrdersTabs(selectedTab: state.selectedTab, onTabSelected: cubit.selectTab),
                  const Gap(AppGaps.md),
                  Expanded(
                    child: !state.hasLoaded && state.isLoading
                        ? const Center(child: CupertinoActivityIndicator())
                        : !state.hasLoaded && state.failureMessage != null
                        ? _OrdersFailureView(
                            message: state.failureMessage!,
                            onRetry: cubit.loadOrders,
                          )
                        : visibleOrders.isEmpty
                        ? ProfileOrdersEmptyView(
                            tab: state.selectedTab,
                            onGoToCatalogTap: () => context.router.navigate(
                              const LauncherRoute(children: [CatalogRoute()]),
                            ),
                          )
                        : SmartRefresh(
                            onRefresh: cubit.loadOrders,
                            child: ListView.separated(
                              padding: EdgeInsets.fromLTRB(
                                AppSizes.pagePadding,
                                4,
                                AppSizes.pagePadding,
                                context.viewPadding.bottom + 24,
                              ),
                              itemCount: visibleOrders.length,
                              separatorBuilder: (_, _) => const Gap(14),
                              itemBuilder: (_, index) {
                                final order = visibleOrders[index];
                                return ProfileOrderListCard(
                                  order: order,
                                  onTap: () async {
                                    await context.router.push(OrderDetailRoute(order: order));
                                    if (!context.mounted) return;
                                    await cubit.loadOrders();
                                  },
                                  onRateTap: () async {
                                    await context.router.push(OrderReviewRoute(order: order));
                                    if (!context.mounted) return;
                                    await cubit.loadOrders();
                                  },
                                );
                              },
                            ),
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _OrdersFailureView extends StatelessWidget {
  const _OrdersFailureView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.fs15w400.copyWith(color: AppColors.homeTextPrimary),
            ),
            const Gap(AppGaps.lg),
            AppPrimaryButton(label: context.localized.commonRetry, onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
