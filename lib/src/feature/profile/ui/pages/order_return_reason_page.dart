import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_field_error.dart';
import 'package:sartoria/src/feature/profile/bloc/order_return_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_radio_option_card.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_sticky_pill_button.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';

@RoutePage()
class OrderReturnReasonPage extends StatelessWidget {
  const OrderReturnReasonPage({required this.order, required this.selectedItems, super.key});

  final Map<String, dynamic> order;
  final List<Map<String, dynamic>> selectedItems;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrderReturnCubit(repository: context.repository.profileRepository),
      child: _OrderReturnReasonContent(order: order, selectedItems: selectedItems),
    );
  }
}

class _OrderReturnReasonContent extends StatelessWidget {
  const _OrderReturnReasonContent({required this.order, required this.selectedItems});

  final Map<String, dynamic> order;
  final List<Map<String, dynamic>> selectedItems;

  num _calculateRefundTotal() {
    if (selectedItems.isEmpty) return order['total'] as num? ?? 0;
    return selectedItems.fold<num>(0, (sum, item) => sum + (item['price'] as num? ?? 0));
  }

  Future<void> _onSubmit(BuildContext context, OrderReturnState state) async {
    final reference = '${order['reference'] ?? order['order_number'] ?? ''}';
    final currency = '${order['currency'] ?? '₸'}';
    final ok = await context.read<OrderReturnCubit>().submitReturn(
      orderReference: reference,
      selectedItems: selectedItems,
    );
    if (!ok || !context.mounted) return;
    context.router.push(
      OrderReturnSuccessRoute(
        refundAmount: _calculateRefundTotal(),
        currency: currency,
        isCourierPickup: state.handoff == OrderReturnHandoff.courier,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final address = '${order['address'] ?? ''}';

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: BlocBuilder<OrderReturnCubit, OrderReturnState>(
            builder: (context, state) {
              final cubit = context.read<OrderReturnCubit>();

              return Column(
                children: [
                  ProfileSubpageHeader(
                    title: l10n.returnHeaderTitle,
                    onBackTap: () => context.router.maybePop(),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        AppSizes.pagePadding,
                        12,
                        AppSizes.pagePadding,
                        24,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.returnReasonTitle,
                            style: const TextStyle(
                              color: AppColors.black,
                              fontSize: 30,
                              fontWeight: FontWeight.w400,
                              height: 1.15,
                            ),
                          ),
                          const Gap(18),
                          ProfileRadioOptionCard(
                            title: l10n.returnReasonSize,
                            isSelected: state.reason == OrderReturnReason.wrongSize,
                            onTap: () => cubit.selectReason(OrderReturnReason.wrongSize),
                          ),
                          const Gap(10),
                          ProfileRadioOptionCard(
                            title: l10n.returnReasonStyleOrColor,
                            isSelected: state.reason == OrderReturnReason.styleOrColor,
                            onTap: () => cubit.selectReason(OrderReturnReason.styleOrColor),
                          ),
                          const Gap(10),
                          ProfileRadioOptionCard(
                            title: l10n.returnReasonDefect,
                            subtitle: l10n.returnReasonDefectHint,
                            isSelected: state.reason == OrderReturnReason.defect,
                            onTap: () => cubit.selectReason(OrderReturnReason.defect),
                          ),
                          const Gap(10),
                          ProfileRadioOptionCard(
                            title: l10n.returnReasonOther,
                            isSelected: state.reason == OrderReturnReason.other,
                            onTap: () => cubit.selectReason(OrderReturnReason.other),
                          ),
                          const Gap(AppGaps.xl),
                          Text(
                            l10n.returnHandoffTitle,
                            style: AppTextStyles.fs16w500.copyWith(color: AppColors.black),
                          ),
                          const Gap(AppGaps.md),
                          ProfileRadioOptionCard(
                            title: l10n.returnHandoffCourier,
                            subtitle: address,
                            isSelected: state.handoff == OrderReturnHandoff.courier,
                            onTap: () => cubit.selectHandoff(OrderReturnHandoff.courier),
                          ),
                          const Gap(10),
                          ProfileRadioOptionCard(
                            title: l10n.returnHandoffBoutique,
                            subtitle: l10n.returnBoutiqueAddress,
                            isSelected: state.handoff == OrderReturnHandoff.boutique,
                            onTap: () => cubit.selectHandoff(OrderReturnHandoff.boutique),
                          ),
                          if (state.errorMessage != null) ...[
                            const Gap(AppGaps.md),
                            AuthFieldError(message: state.errorMessage!),
                          ],
                        ],
                      ),
                    ),
                  ),
                  ProfileStickyPillButton(
                    label: l10n.returnSubmitButton,
                    isLoading: state.isSubmitting,
                    onTap: () => _onSubmit(context, state),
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
