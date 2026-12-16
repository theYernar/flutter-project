import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_photoshoot_card.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_section_header.dart';

class HomePhotoshootsSection extends StatelessWidget {
  const HomePhotoshootsSection({
    required this.photoshoots,
    required this.onAllShootsTap,
    required this.onPhotoshootTap,
    super.key,
  });

  final List<Map<String, dynamic>> photoshoots;
  final VoidCallback onAllShootsTap;
  final ValueChanged<Map<String, dynamic>> onPhotoshootTap;

  @override
  Widget build(BuildContext context) {
    if (photoshoots.isEmpty) return const SizedBox.shrink();

    final l10n = context.localized;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeader(
          title: l10n.homePhotoshoots,
          actionLabel: l10n.homeAllShoots,
          onActionTap: onAllShootsTap,
        ),
        const Gap(14),
        SizedBox(
          height: HomePhotoshootCard.imageHeight + 48,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: photoshoots.length,
            separatorBuilder: (_, _) => const Gap(12),
            itemBuilder: (_, index) {
              final item = photoshoots[index];
              return HomePhotoshootCard(photoshoot: item, onTap: () => onPhotoshootTap(item));
            },
          ),
        ),
      ],
    );
  }
}
