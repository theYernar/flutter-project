import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class SelectionGarmentStrip extends StatelessWidget {
  const SelectionGarmentStrip({
    required this.garments,
    required this.selectedGarmentId,
    required this.onGarmentSelected,
    required this.onFromCatalogTap,
    super.key,
  });

  final List<Map<String, dynamic>> garments;
  final String selectedGarmentId;
  final ValueChanged<String> onGarmentSelected;
  final VoidCallback onFromCatalogTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.selectionTryOtherItems,
          style: const TextStyle(
            color: AppColors.homeActionLink,
            fontSize: 13.5,
            fontWeight: FontWeight.w400,
          ),
        ),
        const Gap(10),
        SizedBox(
          height: 84,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: garments.length + 1,
            separatorBuilder: (_, _) => const Gap(10),
            itemBuilder: (_, index) {
              if (index == garments.length) {
                return _FromCatalogTile(label: l10n.selectionFromCatalog, onTap: onFromCatalogTap);
              }
              final item = garments[index];
              final id = '${item['id'] ?? ''}';
              final isSelected = id == selectedGarmentId;
              return _GarmentThumbTile(
                imageUrl: '${item['image_url'] ?? ''}',
                isSelected: isSelected,
                onTap: () {
                  HapticFeedback.selectionClick();
                  onGarmentSelected(id);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _GarmentThumbTile extends StatelessWidget {
  const _GarmentThumbTile({required this.imageUrl, required this.isSelected, required this.onTap});

  final String imageUrl;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BouncyButton(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        width: 66,
        height: 84,
        padding: isSelected ? const EdgeInsets.all(2.5) : EdgeInsets.zero,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: isSelected ? Border.all(color: AppColors.homeTextPrimary, width: 1.3) : null,
        ),
        child: AppMediaImage(
          imageUrl: imageUrl,
          width: double.infinity,
          height: double.infinity,
          borderRadius: BorderRadius.circular(isSelected ? 11 : 13),
          alignment: Alignment.topCenter,
        ),
      ),
    );
  }
}

class _FromCatalogTile extends StatelessWidget {
  const _FromCatalogTile({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BouncyButton(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: Container(
        width: 66,
        height: 84,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: AppColors.homeSearchFill,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.add_rounded, size: 20, color: AppColors.homeActionLink),
            const Gap(4),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.homeActionLink,
                fontSize: 11.5,
                fontWeight: FontWeight.w400,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
