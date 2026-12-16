import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class CheckoutPaymentSelector extends StatelessWidget {
  const CheckoutPaymentSelector({
    required this.methods,
    required this.selectedMethodId,
    required this.onMethodSelected,
    this.showSectionTitle = true,
    super.key,
  });

  final List<Map<String, dynamic>> methods;
  final String selectedMethodId;
  final ValueChanged<String> onMethodSelected;
  final bool showSectionTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showSectionTitle) ...[
          Text(
            context.localized.checkoutPayment,
            style: const TextStyle(
              color: AppColors.homeActionLink,
              fontSize: 13.5,
              fontWeight: FontWeight.w400,
            ),
          ),
          const Gap(12),
        ],
        for (var i = 0; i < methods.length; i++) ...[
          if (i > 0) const Gap(12),
          _PaymentOptionCard(
            method: methods[i],
            isSelected: '${methods[i]['id'] ?? ''}' == selectedMethodId,
            onTap: () {
              HapticFeedback.selectionClick();
              onMethodSelected('${methods[i]['id'] ?? ''}');
            },
          ),
        ],
      ],
    );
  }
}

class _PaymentOptionCard extends StatelessWidget {
  const _PaymentOptionCard({required this.method, required this.isSelected, required this.onTap});

  final Map<String, dynamic> method;
  final bool isSelected;
  final VoidCallback onTap;

  IconData _iconForMethod(String id) {
    return switch (id) {
      'apple_pay' => Icons.phone_iphone_rounded,
      _ => Icons.credit_card_outlined,
    };
  }

  @override
  Widget build(BuildContext context) {
    final id = '${method['id'] ?? ''}';
    final title = '${method['title'] ?? ''}';
    final subtitle = '${method['subtitle'] ?? ''}';

    return BouncyButton(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.homeBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? AppColors.homeTextPrimary : AppColors.homeSearchChipBorder,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.black : AppColors.homeSearchFill,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(
                _iconForMethod(id),
                size: 20,
                color: isSelected ? Colors.white : AppColors.homeTextPrimary,
              ),
            ),
            const Gap(14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.homeTextPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (subtitle.isNotEmpty) ...[
                    const Gap(2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: AppColors.homeTextSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const Gap(12),
            _PaymentRadioDot(isSelected: isSelected),
          ],
        ),
      ),
    );
  }
}

class _PaymentRadioDot extends StatelessWidget {
  const _PaymentRadioDot({required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.homeBg,
        border: Border.all(
          color: isSelected ? AppColors.black : AppColors.homeSearchChipBorder,
          width: isSelected ? 6 : 1.5,
        ),
      ),
    );
  }
}
