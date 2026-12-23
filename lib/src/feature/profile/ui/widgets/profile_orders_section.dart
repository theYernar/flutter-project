import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_empty_orders_card.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_order_card.dart';

class ProfileOrdersSection extends StatelessWidget {
  const ProfileOrdersSection({
    required this.orders,
    required this.onAllOrdersTap,
    required this.onOrderTap,
    required this.onGoToCatalogTap,
    super.key,
  });

  final List<Map<String, dynamic>> orders;
  final VoidCallback onAllOrdersTap;
  final ValueChanged<Map<String, dynamic>> onOrderTap;
  final VoidCallback onGoToCatalogTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.pagePadding),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.profileMyOrders,
                style: AppTextStyles.fs17w500.copyWith(color: AppColors.black),
              ),
              if (orders.isNotEmpty)
                BouncyButton(
                  onTap: onAllOrdersTap,
                  child: Text(
                    l10n.profileAll,
                    style: AppTextStyles.fs14w400.copyWith(
                      color: AppColors.homeTextPrimary,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.homeTextPrimary,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const Gap(14),
        if (orders.isEmpty)
          ProfileEmptyOrdersCard(onGoToCatalogTap: onGoToCatalogTap)
        else
          SizedBox(
            height: 104,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.pagePadding),
              itemCount: orders.length,
              separatorBuilder: (_, _) => const Gap(AppGaps.md),
              itemBuilder: (_, index) {
                final order = orders[index];
                return ProfileOrderCard(order: order, onTap: () => onOrderTap(order));
              },
            ),
          ),
      ],
    );
  }
}
