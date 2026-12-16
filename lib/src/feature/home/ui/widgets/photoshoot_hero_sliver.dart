import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class PhotoshootHeroSliver extends StatelessWidget {
  const PhotoshootHeroSliver({
    required this.imageUrl,
    required this.eyebrow,
    required this.title,
    required this.meta,
    required this.collapseProgressListenable,
    required this.onBackTap,
    required this.onShareTap,
    super.key,
  });

  final String imageUrl;
  final String eyebrow;
  final String title;
  final String meta;
  final ValueListenable<double> collapseProgressListenable;
  final VoidCallback onBackTap;
  final VoidCallback onShareTap;

  static double resolvedHeight(BuildContext context) =>
      (context.screenSize.height * 0.62).clamp(440.0, 560.0);

  @override
  Widget build(BuildContext context) {
    final heroHeight = resolvedHeight(context);

    return ValueListenableBuilder<double>(
      valueListenable: collapseProgressListenable,
      builder: (_, progress, _) {
        final iconColor = Color.lerp(Colors.white, AppColors.homeTextPrimary, progress)!;
        final overlayStyle = progress >= 0.5
            ? SystemUiOverlayStyle.dark
            : SystemUiOverlayStyle.light;

        return SliverAppBar(
          pinned: true,
          stretch: true,
          expandedHeight: heroHeight,
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: AppColors.homeBg,
          surfaceTintColor: Colors.transparent,
          systemOverlayStyle: overlayStyle,
          automaticallyImplyLeading: false,
          centerTitle: true,
          title: Opacity(
            opacity: progress,
            child: Text(
              title.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                letterSpacing: 2.6,
              ),
            ),
          ),
          leading: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: BouncyButton(
              onTap: () {
                HapticFeedback.selectionClick();
                onBackTap();
              },
              child: Center(child: Icon(Icons.chevron_left_rounded, color: iconColor, size: 30)),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: BouncyButton(
                onTap: () {
                  HapticFeedback.selectionClick();
                  onShareTap();
                },
                child: SizedBox(
                  width: 40,
                  height: 40,
                  child: Center(child: Icon(Icons.ios_share_rounded, color: iconColor, size: 22)),
                ),
              ),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Opacity(
              opacity: progress,
              child: const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
            ),
          ),
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                AppMediaImage(
                  imageUrl: imageUrl,
                  width: double.infinity,
                  alignment: Alignment.topCenter,
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.0, 0.25, 0.55, 1.0],
                      colors: [
                        Colors.black.withValues(alpha: 0.35),
                        Colors.transparent,
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.68),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 22,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (eyebrow.isNotEmpty)
                        Text(
                          eyebrow,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontSize: 13.5,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      if (title.isNotEmpty) ...[
                        const Gap(6),
                        Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 31,
                            fontWeight: FontWeight.w300,
                            height: 1.15,
                          ),
                        ),
                      ],
                      if (meta.isNotEmpty) ...[
                        const Gap(8),
                        Text(
                          meta,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 13.5,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
