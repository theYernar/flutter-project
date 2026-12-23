import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/presentation/widgets/media/full_screen_image_viewer.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class ProductGalleryHeader extends StatefulWidget {
  const ProductGalleryHeader({
    required this.heroTagPrefix,
    required this.images,
    required this.title,
    required this.expandedHeight,
    required this.isFavorite,
    required this.onBackTap,
    required this.onShareTap,
    required this.onFavoriteTap,
    super.key,
  });

  final String heroTagPrefix;
  final List<String> images;
  final String title;
  final double expandedHeight;
  final bool isFavorite;
  final VoidCallback onBackTap;
  final VoidCallback onShareTap;
  final VoidCallback onFavoriteTap;

  @override
  State<ProductGalleryHeader> createState() => _ProductGalleryHeaderState();
}

class _ProductGalleryHeaderState extends State<ProductGalleryHeader> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  String _heroTagFor(int index) => '${widget.heroTagPrefix}_${identityHashCode(this)}_photo_$index';

  void _openFullScreen(int index) {
    HapticFeedback.selectionClick();
    FullScreenImageViewer.show(
      context,
      images: widget.images,
      initialIndex: index,
      heroTagBuilder: _heroTagFor,
      onPageChanged: (newIndex) {
        if (!mounted || !_pageController.hasClients) return;
        _pageController.jumpToPage(newIndex);
        if (_currentIndex != newIndex) {
          setState(() => _currentIndex = newIndex);
        }
      },
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.images.length;
    final topPadding = context.viewPadding.top;
    const toolbarHeight = 56.0;

    return SliverAppBar(
      pinned: true,
      stretch: true,
      automaticallyImplyLeading: false,
      expandedHeight: widget.expandedHeight,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.homeBg,
      surfaceTintColor: Colors.transparent,
      titleSpacing: 0,
      title: _SliverToolbarOverlay(
        title: widget.title,
        expandedHeight: widget.expandedHeight,
        topPadding: topPadding,
        toolbarHeight: toolbarHeight,
        isFavorite: widget.isFavorite,
        onBackTap: widget.onBackTap,
        onShareTap: widget.onShareTap,
        onFavoriteTap: widget.onFavoriteTap,
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            if (total == 0)
              const ColoredBox(color: AppColors.homeCardBg)
            else
              PageView.builder(
                controller: _pageController,
                itemCount: total,
                onPageChanged: (index) => setState(() => _currentIndex = index),
                itemBuilder: (_, index) => GestureDetector(
                  onTap: () => _openFullScreen(index),
                  child: Hero(
                    tag: _heroTagFor(index),
                    child: AppMediaImage(
                      imageUrl: widget.images[index],
                      width: double.infinity,
                      alignment: Alignment.topCenter,
                    ),
                  ),
                ),
              ),
            if (total > 1)
              Positioned(
                left: 16,
                bottom: 36,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    '${_currentIndex + 1} / $total',
                    style: const TextStyle(
                      color: AppColors.homeTextPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      height: 1.1,
                    ),
                  ),
                ),
              ),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SizedBox(
                height: 22,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.homeBg,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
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

class _SliverToolbarOverlay extends StatelessWidget {
  const _SliverToolbarOverlay({
    required this.title,
    required this.expandedHeight,
    required this.topPadding,
    required this.toolbarHeight,
    required this.isFavorite,
    required this.onBackTap,
    required this.onShareTap,
    required this.onFavoriteTap,
  });

  final String title;
  final double expandedHeight;
  final double topPadding;
  final double toolbarHeight;
  final bool isFavorite;
  final VoidCallback onBackTap;
  final VoidCallback onShareTap;
  final VoidCallback onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    final settings = context.dependOnInheritedWidgetOfExactType<FlexibleSpaceBarSettings>();
    final minExtent = settings?.minExtent ?? (topPadding + toolbarHeight);
    final maxExtent = settings?.maxExtent ?? (topPadding + expandedHeight);
    final currentExtent = settings?.currentExtent ?? maxExtent;
    final range = (maxExtent - minExtent).clamp(1.0, double.infinity);
    final collapsedProgress = (1.0 - (currentExtent - minExtent) / range).clamp(0.0, 1.0);
    final titleOpacity = ((collapsedProgress - 0.65) / 0.35).clamp(0.0, 1.0);
    final circleOpacity = (1.0 - collapsedProgress * 1.4).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          _AdaptiveCircleButton(
            circleOpacity: circleOpacity,
            onTap: onBackTap,
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: AppColors.homeTextPrimary,
              size: 18,
            ),
          ),
          Expanded(
            child: Opacity(
              opacity: titleOpacity,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  title.toUpperCase(),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.homeTextPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 3.0,
                  ),
                ),
              ),
            ),
          ),
          _AdaptiveCircleButton(
            circleOpacity: circleOpacity,
            onTap: onShareTap,
            child: const Icon(Icons.ios_share_rounded, color: AppColors.homeTextPrimary, size: 19),
          ),
          const Gap(8),
          _AdaptiveCircleButton(
            circleOpacity: circleOpacity,
            onTap: () {
              HapticFeedback.selectionClick();
              onFavoriteTap();
            },
            child: isFavorite
                ? const Icon(Icons.favorite_rounded, color: AppColors.saleAccent, size: 20)
                : Assets.icons.favorite.svg(
                    width: 20,
                    height: 20,
                    colorFilter: const ColorFilter.mode(AppColors.homeTextPrimary, BlendMode.srcIn),
                  ),
          ),
        ],
      ),
    );
  }
}

class _AdaptiveCircleButton extends StatelessWidget {
  const _AdaptiveCircleButton({
    required this.circleOpacity,
    required this.onTap,
    required this.child,
  });

  final double circleOpacity;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BouncyButton(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.92 * circleOpacity),
          shape: BoxShape.circle,
          boxShadow: circleOpacity > 0.1
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06 * circleOpacity),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}
