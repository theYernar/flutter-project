import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class FullScreenImageViewer extends StatefulWidget {
  const FullScreenImageViewer({
    required this.images,
    required this.initialIndex,
    required this.heroTagBuilder,
    this.onPageChanged,
    super.key,
  });

  final List<String> images;
  final int initialIndex;
  final String Function(int index) heroTagBuilder;
  final ValueChanged<int>? onPageChanged;

  static Future<int?> show(
    BuildContext context, {
    required List<String> images,
    required int initialIndex,
    required String Function(int index) heroTagBuilder,
    ValueChanged<int>? onPageChanged,
  }) {
    if (images.isEmpty) return Future<int?>.value();

    final safeIndex = initialIndex.clamp(0, images.length - 1);
    return Navigator.of(context, rootNavigator: true).push<int>(
      PageRouteBuilder<int>(
        opaque: false,
        barrierColor: Colors.transparent,
        transitionDuration: const Duration(milliseconds: 280),
        reverseTransitionDuration: const Duration(milliseconds: 240),
        pageBuilder: (_, _, _) => FullScreenImageViewer(
          images: images,
          initialIndex: safeIndex,
          heroTagBuilder: heroTagBuilder,
          onPageChanged: onPageChanged,
        ),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: child,
          );
        },
      ),
    );
  }

  @override
  State<FullScreenImageViewer> createState() => _FullScreenImageViewerState();
}

class _FullScreenImageViewerState extends State<FullScreenImageViewer> {
  late final PageController _pageController;
  late int _currentIndex;
  bool _isZoomed = false;
  bool _showChrome = true;
  double _verticalDragOffset = 0;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: _currentIndex);
  }

  void _close() {
    Navigator.of(context).pop(_currentIndex);
  }

  void _handleVerticalDragUpdate(DragUpdateDetails details) {
    if (_isZoomed) return;
    setState(() => _verticalDragOffset += details.delta.dy);
  }

  void _handleVerticalDragEnd(DragEndDetails details) {
    if (_isZoomed) return;
    final velocity = details.primaryVelocity ?? 0;
    if (_verticalDragOffset.abs() > 110 || velocity.abs() > 700) {
      _close();
      return;
    }
    setState(() => _verticalDragOffset = 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.images.length;
    final dragFraction = (_verticalDragOffset.abs() / 320).clamp(0.0, 1.0);
    final backgroundOpacity = (1.0 - dragFraction * 0.75).clamp(0.0, 1.0);
    final imageScale = (1.0 - dragFraction * 0.14).clamp(0.86, 1.0);
    final chromeVisible = _showChrome && _verticalDragOffset == 0;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: Colors.black.withValues(alpha: backgroundOpacity)),
            GestureDetector(
              onVerticalDragUpdate: _isZoomed ? null : _handleVerticalDragUpdate,
              onVerticalDragEnd: _isZoomed ? null : _handleVerticalDragEnd,
              child: Transform.translate(
                offset: Offset(0, _verticalDragOffset),
                child: Transform.scale(
                  scale: imageScale,
                  child: PageView.builder(
                    controller: _pageController,
                    physics: _isZoomed
                        ? const NeverScrollableScrollPhysics()
                        : const BouncingScrollPhysics(),
                    itemCount: total,
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                        _isZoomed = false;
                      });
                      widget.onPageChanged?.call(index);
                    },
                    itemBuilder: (_, index) => _ZoomableGallerySlide(
                      imageUrl: widget.images[index],
                      heroTag: widget.heroTagBuilder(index),
                      onSingleTap: () => setState(() => _showChrome = !_showChrome),
                      onZoomChanged: (zoomed) {
                        if (_isZoomed != zoomed) {
                          setState(() => _isZoomed = zoomed);
                        }
                      },
                    ),
                  ),
                ),
              ),
            ),
            IgnorePointer(
              ignoring: !chromeVisible,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 180),
                opacity: chromeVisible ? 1 : 0,
                child: SafeArea(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            if (total > 1)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                child: Text(
                                  '${_currentIndex + 1} / $total',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: BouncyButton(
                                onTap: () {
                                  HapticFeedback.selectionClick();
                                  _close();
                                },
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.16),
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: const Icon(
                                    Icons.close_rounded,
                                    color: Colors.white,
                                    size: 22,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      if (total > 1)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 18),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              for (var i = 0; i < total; i++) ...[
                                if (i > 0) const Gap(6),
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  width: i == _currentIndex ? 20 : 6,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color: i == _currentIndex
                                        ? Colors.white
                                        : Colors.white.withValues(alpha: 0.35),
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                ),
                              ],
                            ],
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

class _ZoomableGallerySlide extends StatefulWidget {
  const _ZoomableGallerySlide({
    required this.imageUrl,
    required this.heroTag,
    required this.onSingleTap,
    required this.onZoomChanged,
  });

  final String imageUrl;
  final String heroTag;
  final VoidCallback onSingleTap;
  final ValueChanged<bool> onZoomChanged;

  @override
  State<_ZoomableGallerySlide> createState() => _ZoomableGallerySlideState();
}

class _ZoomableGallerySlideState extends State<_ZoomableGallerySlide>
    with SingleTickerProviderStateMixin {
  final TransformationController _transformationController = TransformationController();
  late final AnimationController _zoomAnimationController;
  Animation<Matrix4>? _zoomAnimation;
  TapDownDetails? _doubleTapDetails;

  @override
  void initState() {
    super.initState();
    _zoomAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    )..addListener(_onZoomAnimationTick);
    _transformationController.addListener(_onTransformChanged);
  }

  void _onZoomAnimationTick() {
    final animation = _zoomAnimation;
    if (animation == null) return;
    _transformationController.value = animation.value;
  }

  void _onTransformChanged() {
    final scale = _transformationController.value.getMaxScaleOnAxis();
    widget.onZoomChanged(scale > 1.02);
  }

  void _handleDoubleTap() {
    final currentScale = _transformationController.value.getMaxScaleOnAxis();
    final Matrix4 targetMatrix;

    if (currentScale > 1.05) {
      targetMatrix = Matrix4.identity();
    } else {
      const targetScale = 2.5;
      final tapPosition = _doubleTapDetails?.localPosition ?? Offset.zero;
      targetMatrix = Matrix4.identity()
        ..translateByDouble(
          -tapPosition.dx * (targetScale - 1),
          -tapPosition.dy * (targetScale - 1),
          0,
          1,
        )
        ..scaleByDouble(targetScale, targetScale, 1, 1);
    }

    _zoomAnimation = Matrix4Tween(
      begin: _transformationController.value,
      end: targetMatrix,
    ).animate(CurvedAnimation(parent: _zoomAnimationController, curve: Curves.easeOutCubic));
    _zoomAnimationController.forward(from: 0);
  }

  @override
  void dispose() {
    _zoomAnimationController
      ..removeListener(_onZoomAnimationTick)
      ..dispose();
    _transformationController
      ..removeListener(_onTransformChanged)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onSingleTap,
      onDoubleTapDown: (details) => _doubleTapDetails = details,
      onDoubleTap: _handleDoubleTap,
      child: InteractiveViewer(
        transformationController: _transformationController,
        minScale: 1.0,
        maxScale: 4.0,
        clipBehavior: Clip.none,
        child: Center(
          child: Hero(
            tag: widget.heroTag,
            child: AppMediaImage(
              imageUrl: widget.imageUrl,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.contain,
              backgroundColor: Colors.transparent,
            ),
          ),
        ),
      ),
    );
  }
}
