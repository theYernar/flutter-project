import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class AddressLabelSelector extends StatelessWidget {
  const AddressLabelSelector({required this.selectedType, required this.onTypeSelected, super.key});

  final String selectedType;
  final ValueChanged<String> onTypeSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final options = [
      (type: 'home', icon: Icons.home_outlined, label: l10n.addressLabelHome),
      (type: 'work', icon: Icons.work_outline_rounded, label: l10n.addressLabelWork),
      (type: 'other', icon: Icons.edit_outlined, label: l10n.addressLabelOther),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.addressLabelTitle,
          style: const TextStyle(
            color: AppColors.homeActionLink,
            fontSize: 13.5,
            fontWeight: FontWeight.w400,
          ),
        ),
        const Gap(12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: options.map((option) {
            final isSelected = option.type == selectedType;

            return BouncyButton(
              onTap: () {
                HapticFeedback.selectionClick();
                onTypeSelected(option.type);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.black : AppColors.homeBg,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(
                    color: isSelected ? AppColors.black : AppColors.homeSearchChipBorder,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      option.icon,
                      size: 17,
                      color: isSelected ? Colors.white : AppColors.homeTextPrimary,
                    ),
                    const Gap(7),
                    Text(
                      option.label,
                      style: TextStyle(
                        color: isSelected ? Colors.white : AppColors.homeTextPrimary,
                        fontSize: 14.5,
                        fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
