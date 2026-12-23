import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/profile/bloc/order_return_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_sticky_pill_button.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/return_selectable_item_row.dart';

@RoutePage()
class OrderReturnItemsPage extends StatelessWidget {
  const OrderReturnItemsPage({required this.order, super.key});

  final Map<String, dynamic> order;

  List<Map<String, dynamic>> _extractItems() {
    return (order['items'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final items = _extractItems();
    final initialSelected = items
        .asMap()
        .entries
        .map((entry) => '${entry.value['id'] ?? 'item_${entry.key}'}')
        .toSet();

    return BlocProvider(
      create: (_) => OrderReturnCubit(initialSelectedItemIds: initialSelected),
      child: _OrderReturnItemsContent(order: order, items: items),
    );
  }
}

class _OrderReturnItemsContent extends StatelessWidget {
  const _OrderReturnItemsContent({required this.order, required this.items});

  final Map<String, dynamic> order;
  final List<Map<String, dynamic>> items;

  String _itemId(Map<String, dynamic> item, int index) => '${item['id'] ?? 'item_$index'}';

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final returnUntil = '${order['return_until'] ?? ''}';

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: BlocBuilder<OrderReturnCubit, OrderReturnState>(
            builder: (context, state) {
              final selectedItems = <Map<String, dynamic>>[
                for (var i = 0; i < items.length; i++)
                  if (state.selectedItemIds.contains(_itemId(items[i], i))) items[i],
              ];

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
                            l10n.returnWhatTitle,
                            style: const TextStyle(
                              color: AppColors.black,
                              fontSize: 30,
                              fontWeight: FontWeight.w400,
                              height: 1.15,
                            ),
                          ),
                          if (returnUntil.isNotEmpty) ...[
                            const Gap(6),
                            Text(
                              l10n.returnUntilSubtitle(returnUntil),
                              style: AppTextStyles.fs15w400.copyWith(
                                color: AppColors.homeTextSecondary,
                              ),
                            ),
                          ],
                          const Gap(AppGaps.md),
                          for (var i = 0; i < items.length; i++)
                            ReturnSelectableItemRow(
                              item: items[i],
                              isSelected: state.selectedItemIds.contains(_itemId(items[i], i)),
                              onToggle: () =>
                                  context.read<OrderReturnCubit>().toggleItem(_itemId(items[i], i)),
                            ),
                        ],
                      ),
                    ),
                  ),
                  ProfileStickyPillButton(
                    label: l10n.authContinue,
                    isEnabled: selectedItems.isNotEmpty,
                    onTap: () => context.router.push(
                      OrderReturnReasonRoute(order: order, selectedItems: selectedItems),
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
