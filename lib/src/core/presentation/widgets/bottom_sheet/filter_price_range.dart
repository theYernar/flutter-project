import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class FilterPriceRange extends StatelessWidget {
  const FilterPriceRange({required this.minController, required this.maxController, super.key});

  final TextEditingController minController;
  final TextEditingController maxController;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Row(
      children: [
        Expanded(
          child: _PriceField(
            prefix: l10n.filterPriceFrom,
            controller: minController,
            hint: '30 000',
          ),
        ),
        const Gap(12),
        Expanded(
          child: _PriceField(prefix: l10n.filterPriceTo, controller: maxController, hint: '80 000'),
        ),
      ],
    );
  }
}

class _PriceField extends StatelessWidget {
  const _PriceField({required this.prefix, required this.controller, required this.hint});

  final String prefix;
  final TextEditingController controller;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.homeBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.homeSearchChipBorder),
      ),
      child: Row(
        children: [
          Text(
            prefix,
            style: const TextStyle(
              color: AppColors.homeTextSecondary,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          const Gap(8),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              cursorColor: AppColors.brandBrown,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
              decoration: InputDecoration(
                isCollapsed: true,
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                hintText: hint,
                hintStyle: TextStyle(
                  color: AppColors.homeTextSecondary.withValues(alpha: 0.6),
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
