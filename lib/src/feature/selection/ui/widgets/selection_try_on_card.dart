import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/selection/bloc/selection_cubit.dart';

class SelectionTryOnCard extends StatelessWidget {
  const SelectionTryOnCard({
    required this.imageUrl,
    required this.isAiMode,
    required this.isSaved,
    required this.overlay,
    required this.onSaveTap,
    required this.onShareTap,
    required this.onImageTap,
    super.key,
  });

  final String imageUrl;
  final bool isAiMode;
  final bool isSaved;
  final SelectionTryOnOverlay overlay;
  final VoidCallback onSaveTap;
  final VoidCallback onShareTap;
  final VoidCallback onImageTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final isOverlayVisible = overlay != SelectionTryOnOverlay.none;
    final overlayText = overlay == SelectionTryOnOverlay.creatingLook
        ? l10n.selectionCreatingLook
        : l10n.selectionTryingOn;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: AspectRatio(
        aspectRatio: 0.96,
        child: Stack(
          fit: StackFit.expand,
          children: [
            GestureDetector(
              onTap: onImageTap,
              child: AppMediaImage(
                imageUrl: imageUrl,
                width: double.infinity,
                alignment: Alignment.topCenter,
              ),
            ),
            Positioned(
              top: 12,
              right: 12,
              child: Column(
                children: [
                  BouncyButton(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      onSaveTap();
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: isSaved ? AppColors.black : Colors.white.withValues(alpha: 0.92),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.bookmark_border_rounded,
                        size: 20,
                        color: isSaved ? Colors.white : AppColors.homeTextPrimary,
                      ),
                    ),
                  ),
                  const Gap(10),
                  BouncyButton(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      onShareTap();
                    },
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.ios_share_rounded,
                        size: 19,
                        color: AppColors.homeTextPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 12,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.auto_awesome_outlined, size: 14, color: Colors.white),
                    const Gap(6),
                    Text(
                      isAiMode ? l10n.favoriteAiLookBadge : l10n.selectionOnModelBadge,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            IgnorePointer(
              ignoring: !isOverlayVisible,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 220),
                opacity: isOverlayVisible ? 1 : 0,
                child: Container(
                  color: Colors.white.withValues(alpha: 0.84),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const _SpinningEmblem(),
                      const Gap(12),
                      Text(
                        overlayText,
                        style: const TextStyle(
                          color: AppColors.homeTextPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpinningEmblem extends StatefulWidget {
  const _SpinningEmblem();

  @override
  State<_SpinningEmblem> createState() => _SpinningEmblemState();
}

class _SpinningEmblemState extends State<_SpinningEmblem> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 8))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: Assets.icons.eLogoOutline.svg(width: 68, height: 68),
    );
  }
}
