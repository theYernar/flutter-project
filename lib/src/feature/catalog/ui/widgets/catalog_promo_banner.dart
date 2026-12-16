import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class CatalogPromoBanner extends StatelessWidget {
  const CatalogPromoBanner({required this.banner, required this.onTap, super.key});

  final Map<String, dynamic> banner;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final imageUrl = '${banner['image_url'] ?? ''}';
    final season = '${banner['season'] ?? ''}';
    final title = '${banner['title'] ?? ''}';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: BouncyButton(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: SizedBox(
            width: double.infinity,
            height: 184,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AppMediaImage(
                  imageUrl: imageUrl,
                  width: double.infinity,
                  height: 184,
                  alignment: Alignment.topCenter,
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.0, 0.45, 1.0],
                      colors: [
                        Colors.black.withValues(alpha: 0.08),
                        Colors.black.withValues(alpha: 0.16),
                        Colors.black.withValues(alpha: 0.65),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (season.isNotEmpty)
                              Text(
                                season,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.88),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            if (title.isNotEmpty) ...[
                              const Gap(4),
                              Text(
                                title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w300,
                                  height: 1.15,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const Gap(8),
                      const Padding(
                        padding: EdgeInsets.only(bottom: 4),
                        child: Icon(Icons.chevron_right_rounded, color: Colors.white, size: 24),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
