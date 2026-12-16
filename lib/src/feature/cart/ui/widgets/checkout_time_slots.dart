import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class CheckoutTimeSlots extends StatelessWidget {
  const CheckoutTimeSlots({
    required this.title,
    required this.slots,
    required this.selectedSlotId,
    required this.onSlotSelected,
    this.isEnabled = true,
    this.disabledHint,
    super.key,
  });

  final String title;
  final List<Map<String, dynamic>> slots;
  final String selectedSlotId;
  final ValueChanged<String> onSlotSelected;
  final bool isEnabled;
  final String? disabledHint;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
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
          children: slots.map((slot) {
            final id = '${slot['id'] ?? ''}';
            final label = '${slot['label'] ?? ''}';
            final isSelected = isEnabled && id == selectedSlotId;

            return BouncyButton(
              onTap: () {
                if (!isEnabled) return;
                HapticFeedback.selectionClick();
                onSlotSelected(id);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.black : AppColors.homeBg,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.black
                        : isEnabled
                        ? AppColors.homeSearchChipBorder
                        : AppColors.profileDivider,
                  ),
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : isEnabled
                        ? AppColors.homeTextPrimary
                        : AppColors.homeSearchHint,
                    fontSize: 14.5,
                    fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        if (!isEnabled && disabledHint != null && disabledHint!.isNotEmpty) ...[
          const Gap(12),
          Text(
            disabledHint!,
            style: const TextStyle(
              color: AppColors.homeTextSecondary,
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ],
    );
  }
}
