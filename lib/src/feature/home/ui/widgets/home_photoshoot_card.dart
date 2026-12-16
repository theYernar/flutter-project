import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_media_image.dart';

class HomePhotoshootCard extends StatelessWidget {
  const HomePhotoshootCard({required this.photoshoot, required this.onTap, super.key});

  final Map<String, dynamic> photoshoot;
  final VoidCallback onTap;

  static const double cardWidth = 212;
  static const double imageHeight = 272;

  @override
  Widget build(BuildContext context) {
    final imageUrl = '${photoshoot['image_url'] ?? ''}';
    final title = '${photoshoot['title'] ?? ''}';
    final subtitle = '${photoshoot['subtitle'] ?? ''}';

    return BouncyButton(
      onTap: onTap,
      child: SizedBox(
        width: cardWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeMediaImage(
              imageUrl: imageUrl,
              width: cardWidth,
              height: imageHeight,
              borderRadius: BorderRadius.circular(16),
              alignment: Alignment.topCenter,
            ),
            const Gap(10),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 1.25,
              ),
            ),
            if (subtitle.isNotEmpty) ...[
              const Gap(2),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.homeTextSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 1.25,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
