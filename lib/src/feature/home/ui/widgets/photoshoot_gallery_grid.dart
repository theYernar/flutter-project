import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class PhotoshootGalleryGrid extends StatelessWidget {
  const PhotoshootGalleryGrid({
    required this.frames,
    required this.products,
    required this.onProductTap,
    this.videoPreviewUrl,
    this.videoDuration,
    this.onWatchVideoTap,
    super.key,
  });

  final List<Map<String, dynamic>> frames;
  final List<Map<String, dynamic>> products;
  final String? videoPreviewUrl;
  final String? videoDuration;
  final VoidCallback? onWatchVideoTap;
  final ValueChanged<Map<String, dynamic>> onProductTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (frames.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              itemCount: frames.length,
              itemBuilder: (_, index) {
                final frame = frames[index];
                return ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: AppMediaImage(
                    imageUrl: '${frame['image_url'] ?? ''}',
                    width: double.infinity,
                    height: double.infinity,
                    alignment: Alignment.topCenter,
                  ),
                );
              },
            ),
          ),
        if (videoPreviewUrl != null && videoPreviewUrl!.isNotEmpty && onWatchVideoTap != null) ...[
          const Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: BouncyButton(
              onTap: () {
                HapticFeedback.selectionClick();
                onWatchVideoTap!();
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: SizedBox(
                  height: 210,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      AppMediaImage(
                        imageUrl: videoPreviewUrl!,
                        width: double.infinity,
                        alignment: Alignment.topCenter,
                      ),
                      ColoredBox(color: Colors.black.withValues(alpha: 0.36)),
                      Center(
                        child: Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.92),
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.play_arrow_rounded,
                            color: AppColors.homeTextPrimary,
                            size: 30,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 16,
                        right: 16,
                        bottom: 14,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                l10n.photoshootWatchVideo,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            if (videoDuration != null && videoDuration!.isNotEmpty)
                              Text(
                                videoDuration!,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.85),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
        if (products.isNotEmpty) ...[
          const Gap(26),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              l10n.photoshootInThisShoot,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 19,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          const Gap(14),
          SizedBox(
            height: 244,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: products.length,
              separatorBuilder: (_, _) => const Gap(12),
              itemBuilder: (_, index) {
                final item = products[index];
                return _ShootProductCard(item: item, onTap: () => onProductTap(item));
              },
            ),
          ),
        ],
      ],
    );
  }
}

class _ShootProductCard extends StatelessWidget {
  const _ShootProductCard({required this.item, required this.onTap});

  final Map<String, dynamic> item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final price = (item['price'] as num?) ?? 0;
    final currency = '${item['currency'] ?? '₸'}';

    return BouncyButton(
      onTap: onTap,
      child: SizedBox(
        width: 138,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppMediaImage(
              imageUrl: '${item['image_url'] ?? ''}',
              width: 138,
              height: 174,
              borderRadius: BorderRadius.circular(14),
              alignment: Alignment.topCenter,
            ),
            const Gap(8),
            Text(
              '${item['title'] ?? ''}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                height: 1.25,
              ),
            ),
            const Gap(4),
            Text(
              '${price.thousandFormat()} $currency',
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
