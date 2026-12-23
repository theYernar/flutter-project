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
import 'package:sartoria/src/feature/profile/bloc/profile_returns_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_order_list_card.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_status_result_view.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';

@RoutePage()
class ProfileReturnsPage extends StatelessWidget {
  const ProfileReturnsPage({this.initialReturns, super.key});

  final List<Map<String, dynamic>>? initialReturns;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = ProfileReturnsCubit(
          repository: context.repository.profileRepository,
          initialReturns: initialReturns,
        );
        if (initialReturns == null) {
          cubit.loadReturns();
        }
        return cubit;
      },
      child: const _ProfileReturnsContent(),
    );
  }
}

class _ProfileReturnsContent extends StatelessWidget {
  const _ProfileReturnsContent();

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: BlocBuilder<ProfileReturnsCubit, ProfileReturnsState>(
            builder: (context, state) {
              final cubit = context.read<ProfileReturnsCubit>();

              return Column(
                children: [
                  ProfileSubpageHeader(
                    title: l10n.returnsPageTitle,
                    onBackTap: () => context.router.maybePop(),
                  ),
                  Expanded(
                    child: !state.hasLoaded && state.isLoading
                        ? const Center(child: CupertinoActivityIndicator())
                        : !state.hasLoaded && state.failureMessage != null
                        ? _ReturnsFailureView(
                            message: state.failureMessage!,
                            onRetry: cubit.loadReturns,
                          )
                        : state.returns.isEmpty
                        ? ProfileStatusResultView(
                            icon: Icons.undo_rounded,
                            title: l10n.returnsEmptyTitle,
                            subtitle: l10n.returnsEmptySubtitle,
                            actionLabel: l10n.profileMyOrders,
                            onActionTap: () => context.router.push(ProfileOrdersRoute()),
                          )
                        : SmartRefresh(
                            onRefresh: cubit.loadReturns,
                            child: ListView.separated(
                              padding: EdgeInsets.fromLTRB(
                                AppSizes.pagePadding,
                                12,
                                AppSizes.pagePadding,
                                context.viewPadding.bottom + 24,
                              ),
                              itemCount: state.returns.length,
                              separatorBuilder: (_, _) => const Gap(14),
                              itemBuilder: (_, index) {
                                final returnItem = state.returns[index];
                                return ProfileOrderListCard(order: returnItem, onTap: () {});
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

class _ReturnsFailureView extends StatelessWidget {
  const _ReturnsFailureView({required this.message, required this.onRetry});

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
