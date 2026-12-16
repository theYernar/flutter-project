import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class SavedAddressCard extends StatelessWidget {
  const SavedAddressCard({
    required this.address,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final Map<String, dynamic> address;
  final bool isSelected;
  final VoidCallback onTap;

  IconData _iconForType(String type) {
    return switch (type) {
      'home' => Icons.home_outlined,
      'work' => Icons.work_outline_rounded,
      _ => Icons.location_on_outlined,
    };
  }

  @override
  Widget build(BuildContext context) {
    final type = '${address['label_type'] ?? 'other'}';
    final label = '${address['label'] ?? ''}';
    final formatted = '${address['formatted'] ?? ''}';

    return BouncyButton(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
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
            AnimatedContainer(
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
            ),
            const Gap(12),
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: AppColors.homeSearchFill,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(_iconForType(type), size: 19, color: AppColors.homeTextPrimary),
            ),
            const Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.homeTextPrimary,
                      fontSize: 15.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Gap(3),
                  Text(
                    formatted,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.homeTextSecondary,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
