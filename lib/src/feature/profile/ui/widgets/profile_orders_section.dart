import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_order_card.dart';

class ProfileOrdersSection extends StatelessWidget {
  const ProfileOrdersSection({
    required this.orders,
    required this.onAllOrdersTap,
    required this.onOrderTap,
    super.key,
  });

  final List<Map<String, dynamic>> orders;
  final VoidCallback onAllOrdersTap;
  final ValueChanged<Map<String, dynamic>> onOrderTap;

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) return const SizedBox.shrink();

    final l10n = context.localized;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.profileMyOrders,
                style: const TextStyle(
                  color: AppColors.homeTextPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              BouncyButton(
                onTap: onAllOrdersTap,
                child: Text(
                  l10n.profileAll,
                  style: const TextStyle(
                    color: AppColors.homeTextPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.homeTextPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const Gap(14),
        SizedBox(
          height: 104,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: orders.length,
            separatorBuilder: (_, _) => const Gap(12),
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
