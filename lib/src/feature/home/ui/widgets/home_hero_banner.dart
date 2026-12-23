import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/image_luminance_util.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_category_tabs.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_hero_header.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_media_image.dart';

class HomeHeroBanner extends StatefulWidget {
  const HomeHeroBanner({
    required this.hero,
    required this.categories,
    required this.selectedCategoryId,
    required this.onCategorySelected,
    required this.onTagTap,
    required this.onSlideCtaTap,
    required this.onSlideImageChanged,
    required this.onRefresh,
    this.tone = ImageTone.dark,
    this.stretchTriggerOffset = 76,
    super.key,
  });

  final Map<String, dynamic> hero;
  final List<Map<String, dynamic>> categories;
  final String selectedCategoryId;
  final ValueChanged<String> onCategorySelected;
  final ValueChanged<String> onTagTap;
  final ValueChanged<Map<String, dynamic>> onSlideCtaTap;
  final ValueChanged<String> onSlideImageChanged;
  final Future<void> Function() onRefresh;
  final ImageTone tone;
  final double stretchTriggerOffset;

  static double resolvedHeight(BuildContext context) =>
      (context.screenSize.height * 0.62).clamp(480.0, 580.0);

  @override
  State<HomeHeroBanner> createState() => _HomeHeroBannerState();
}

class _HomeHeroBannerState extends State<HomeHeroBanner> {
  final PageController _pageController = PageController();
  int _currentSlideIndex = 0;

  List<Map<String, dynamic>> get _slides {
    final raw = (widget.hero['slides'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    if (raw.isNotEmpty) return raw;
    return [widget.hero];
  }

  @override
  void didUpdateWidget(covariant HomeHeroBanner oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedCategoryId != widget.selectedCategoryId) {
      _currentSlideIndex = 0;
      if (_pageController.hasClients) {
        _pageController.jumpToPage(0);
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final heroHeight = HomeHeroBanner.resolvedHeight(context);
    final topInset = context.viewPadding.top + HomeHeroHeader.height + 8;
    final slides = _slides;
    final safeIndex = _currentSlideIndex.clamp(0, slides.length - 1);
    final activeSlide = slides[safeIndex];

    final season = '${activeSlide['season'] ?? ''}';
    final title = '${activeSlide['title'] ?? ''}';
    final tags = (activeSlide['tags'] as List<dynamic>? ?? const []).map((e) => '$e').toList();
    final cta = '${activeSlide['cta'] ?? ''}';

    final topScrimColor = widget.tone.isTopLight
        ? Colors.white.withValues(alpha: 0.32)
        : Colors.black.withValues(alpha: 0.42);
    final bottomScrimColor = widget.tone.isBottomLight
        ? Colors.white.withValues(alpha: 0.55)
        : Colors.black.withValues(alpha: 0.62);
    final bottomTitleColor = widget.tone.isBottomLight ? AppColors.homeTextPrimary : Colors.white;
    final bottomSeasonColor = bottomTitleColor.withValues(
      alpha: widget.tone.isBottomLight ? 0.75 : 0.9,
    );

    return SliverAppBar(
      primary: false,
      automaticallyImplyLeading: false,
      toolbarHeight: 0,
      collapsedHeight: 0,
      expandedHeight: heroHeight,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      stretch: true,
      stretchTriggerOffset: widget.stretchTriggerOffset,
      onStretchTrigger: widget.onRefresh,
      flexibleSpace: LayoutBuilder(
        builder: (_, constraints) {
          final effectiveHeight = math.max(heroHeight, constraints.maxHeight);
          final extraStretch = math.max(0.0, constraints.maxHeight - heroHeight);

          return ClipRect(
            child: OverflowBox(
              minHeight: heroHeight,
              maxHeight: effectiveHeight,
              alignment: Alignment.bottomCenter,
              child: SizedBox(
                width: double.infinity,
                height: effectiveHeight,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    PageView.builder(
                      controller: _pageController,
                      itemCount: slides.length,
                      onPageChanged: (index) {
                        setState(() => _currentSlideIndex = index);
                        widget.onSlideImageChanged('${slides[index]['image_url'] ?? ''}');
                      },
                      itemBuilder: (_, index) {
                        return HomeMediaImage(
                          imageUrl: '${slides[index]['image_url'] ?? ''}',
                          width: double.infinity,
                          height: effectiveHeight,
                          alignment: Alignment.topCenter,
                        );
                      },
                    ),
                    IgnorePointer(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: const [0.0, 0.28, 0.62, 1.0],
                            colors: [
                              topScrimColor,
                              Colors.transparent,
                              Colors.transparent,
                              bottomScrimColor,
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: topInset + extraStretch,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: HomeCategoryTabs(
                          categories: widget.categories,
                          selectedCategoryId: widget.selectedCategoryId,
                          isLightBackground: widget.tone.isTopLight,
                          onCategorySelected: widget.onCategorySelected,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 20,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (season.isNotEmpty)
                            IgnorePointer(
                              child: AnimatedDefaultTextStyle(
                                duration: const Duration(milliseconds: 250),
                                style: TextStyle(
                                  fontFamily: 'Jost',
                                  color: bottomSeasonColor,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 0.3,
                                ),
                                child: Text(season, textAlign: TextAlign.center),
                              ),
                            ),
                          if (title.isNotEmpty) ...[
                            const Gap(6),
                            IgnorePointer(
                              child: AnimatedDefaultTextStyle(
                                duration: const Duration(milliseconds: 250),
                                style: TextStyle(
                                  fontFamily: 'Jost',
                                  color: bottomTitleColor,
                                  fontSize: 32,
                                  fontWeight: FontWeight.w400,
                                  height: 1.15,
                                ),
                                child: Text(title, textAlign: TextAlign.center),
                              ),
                            ),
                          ],
                          if (tags.isNotEmpty) ...[
                            const Gap(18),
                            Wrap(
                              spacing: 10,
                              runSpacing: 8,
                              alignment: WrapAlignment.center,
                              children: [
                                for (final tag in tags)
                                  _HeroTagChip(
                                    label: tag,
                                    isLightBackground: widget.tone.isBottomLight,
                                    onTap: () => widget.onTagTap(tag),
                                  ),
                              ],
                            ),
                          ] else if (cta.isNotEmpty) ...[
                            const Gap(18),
                            _HeroTagChip(
                              label: cta,
                              isLightBackground: widget.tone.isBottomLight,
                              onTap: () => widget.onSlideCtaTap(activeSlide),
                            ),
                          ],
                          if (slides.length > 1) ...[
                            const Gap(18),
                            _HeroSlideDots(
                              count: slides.length,
                              activeIndex: safeIndex,
                              isLightBackground: widget.tone.isBottomLight,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _HeroSlideDots extends StatelessWidget {
  const _HeroSlideDots({
    required this.count,
    required this.activeIndex,
    required this.isLightBackground,
  });

  final int count;
  final int activeIndex;
  final bool isLightBackground;

  @override
  Widget build(BuildContext context) {
    final activeColor = isLightBackground ? AppColors.homeTextPrimary : Colors.white;
    final inactiveColor = activeColor.withValues(alpha: 0.35);

    return IgnorePointer(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < count; i++) ...[
            if (i > 0) const Gap(6),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: i == activeIndex ? 20 : 6,
              height: 4,
              decoration: BoxDecoration(
                color: i == activeIndex ? activeColor : inactiveColor,
                borderRadius: BorderRadius.circular(100),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _HeroTagChip extends StatelessWidget {
  const _HeroTagChip({required this.label, required this.isLightBackground, required this.onTap});

  final String label;
  final bool isLightBackground;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textColor = isLightBackground ? AppColors.homeTextPrimary : Colors.white;
    final fillColor = isLightBackground
        ? Colors.white.withValues(alpha: 0.18)
        : Colors.black.withValues(alpha: 0.16);
    final borderColor = isLightBackground
        ? AppColors.homeTextPrimary.withValues(alpha: 0.45)
        : Colors.white.withValues(alpha: 0.72);

    return BouncyButton(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
            decoration: BoxDecoration(
              color: fillColor,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: borderColor),
            ),
            child: Text(
              label,
              style: TextStyle(
                color: textColor,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 1.1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
