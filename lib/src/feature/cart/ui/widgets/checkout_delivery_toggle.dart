import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class CheckoutDeliveryToggle extends StatelessWidget {
  const CheckoutDeliveryToggle({
    required this.selectedMethod,
    required this.onMethodSelected,
    super.key,
  });

  final String selectedMethod;
  final ValueChanged<String> onMethodSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.checkoutDeliveryMethod,
          style: const TextStyle(
            color: AppColors.homeActionLink,
            fontSize: 13.5,
            fontWeight: FontWeight.w400,
          ),
        ),
        const Gap(10),
        Container(
          height: 48,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.homeSearchFill,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Row(
            children: [
              Expanded(
                child: _ToggleSegment(
                  icon: Icons.local_shipping_outlined,
                  label: l10n.checkoutCourier,
                  isSelected: selectedMethod == 'courier',
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onMethodSelected('courier');
                  },
                ),
              ),
              Expanded(
                child: _ToggleSegment(
                  icon: Icons.storefront_outlined,
                  label: l10n.checkoutPickup,
                  isSelected: selectedMethod == 'pickup',
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onMethodSelected('pickup');
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ToggleSegment extends StatelessWidget {
  const _ToggleSegment({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foregroundColor = isSelected ? AppColors.homeTextPrimary : AppColors.homeActionLink;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.homeBg : Colors.transparent,
          borderRadius: BorderRadius.circular(100),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: foregroundColor),
            const Gap(8),
            Text(
              label,
              style: TextStyle(
                color: foregroundColor,
                fontSize: 14.5,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
