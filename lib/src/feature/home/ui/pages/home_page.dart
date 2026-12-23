import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/image_luminance_util.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/home/bloc/home_cubit.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_failure_view.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_hero_banner.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_hero_header.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_new_arrivals_section.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_photoshoots_section.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_refresh_indicator.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(repository: context.repository.homeRepository)..loadHome(),
      child: const _HomePageContent(),
    );
  }
}

class _HomePageContent extends StatefulWidget {
  const _HomePageContent();

  @override
  State<_HomePageContent> createState() => _HomePageContentState();
}

class _HomePageContentState extends State<_HomePageContent> {
  static const double _refreshTriggerOffset = 76;

  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _pullOffset = ValueNotifier<double>(0);
  final ValueNotifier<double> _scrollProgress = ValueNotifier<double>(0);
  final ValueNotifier<bool> _isRefreshing = ValueNotifier<bool>(false);
  final ValueNotifier<ImageTone> _heroTone = ValueNotifier<ImageTone>(ImageTone.dark);

  String? _analyzedImageUrl;
  bool _refreshInFlight = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
    _syncHeroToneFromData(context.read<HomeCubit>().state.data);
  }

  void _syncHeroToneFromData(Map<String, dynamic>? data) {
    if (data == null) return;
    final hero = data['hero'] as Map<String, dynamic>? ?? const <String, dynamic>{};
    _syncHeroTone('${hero['image_url'] ?? ''}');
  }

  void _syncHeroTone(String imageUrl) {
    if (_analyzedImageUrl == imageUrl) return;
    _analyzedImageUrl = imageUrl;

    final cached = getCachedImageTone(imageUrl);
    if (cached != null) {
      _heroTone.value = cached;
      return;
    }

    unawaited(_analyzeHeroTone(imageUrl));
  }

  Future<void> _analyzeHeroTone(String imageUrl) async {
    final tone = await analyzeImageTone(imageUrl);
    if (!mounted || _analyzedImageUrl != imageUrl) return;
    _heroTone.value = tone;
  }

  void _handleScroll() {
    if (!mounted || !_scrollController.hasClients) return;

    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _updateScrollMetrics());
      return;
    }

    _updateScrollMetrics();
  }

  void _updateScrollMetrics() {
    if (!mounted || !_scrollController.hasClients) return;

    final pixels = _scrollController.offset;
    final nextPull = pixels < 0 ? -pixels : 0.0;
    if ((_pullOffset.value - nextPull).abs() >= 0.5) {
      _pullOffset.value = nextPull;
    }

    final topPadding = context.viewPadding.top;
    final appBarTotalHeight = topPadding + HomeHeroHeader.height;
    final heroHeight = HomeHeroBanner.resolvedHeight(context);
    final fadeStart = heroHeight - appBarTotalHeight - 60;
    final nextProgress = ((pixels - fadeStart) / 60).clamp(0.0, 1.0);
    if ((_scrollProgress.value - nextProgress).abs() >= 0.01) {
      _scrollProgress.value = nextProgress;
    }
  }

  Future<void> _onRefresh() async {
    if (_refreshInFlight) return;
    _refreshInFlight = true;

    HapticFeedback.mediumImpact();
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) {
      _refreshInFlight = false;
      return;
    }

    _isRefreshing.value = true;
    try {
      await Future.wait([
        context.read<HomeCubit>().loadHome(),
        Future<void>.delayed(const Duration(milliseconds: 500)),
      ]);
    } finally {
      _refreshInFlight = false;
      if (mounted) {
        _isRefreshing.value = false;
      }
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    _pullOffset.dispose();
    _scrollProgress.dispose();
    _isRefreshing.dispose();
    _heroTone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appBarTotalHeight = context.viewPadding.top + HomeHeroHeader.height;

    return Scaffold(
      backgroundColor: AppColors.homeBg,
      body: Stack(
        children: [
          Positioned.fill(
            child: BlocConsumer<HomeCubit, HomeState>(
              listener: (_, state) => _syncHeroToneFromData(state.data),
              builder: (context, state) {
                final data = state.data;

                if (data == null) {
                  return state.maybeWhen(
                    failure: (message, _, _) => HomeFailureView(
                      message: message,
                      onRetry: () => context.read<HomeCubit>().loadHome(),
                    ),
                    orElse: () => const Center(child: CupertinoActivityIndicator()),
                  );
                }

                final categories = _extractMapList(data['categories']);
                final hero = data['hero'] as Map<String, dynamic>? ?? const <String, dynamic>{};
                final photoshoots = _extractMapList(data['photoshoots']);
                final newArrivals = _extractMapList(data['new_arrivals']);

                return CustomScrollView(
                  controller: _scrollController,
                  physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                  slivers: [
                    ValueListenableBuilder<ImageTone>(
                      valueListenable: _heroTone,
                      builder: (_, tone, _) {
                        return HomeHeroBanner(
                          hero: hero,
                          categories: categories,
                          selectedCategoryId: state.selectedCategory,
                          tone: tone,
                          onRefresh: _onRefresh,
                          onCategorySelected: (categoryId) {
                            if (categoryId == 'sale') {
                              context.router.push(const HomeSaleRoute());
                              return;
                            }
                            context.read<HomeCubit>().selectCategory(categoryId);
                          },
                          onTagTap: (tag) {
                            final tagSlugs = hero['tag_slugs'] as Map<dynamic, dynamic>?;
                            final mappedSlug = tagSlugs?[tag] as String?;
                            final id =
                                mappedSlug ??
                                switch (tag.toLowerCase()) {
                                  'платья' => 'demo-dresses',
                                  'жакеты' => 'demo-jackets',
                                  'трикотаж' => 'demo-knitwear',
                                  _ => 'new',
                                };
                            context.router.push(
                              CatalogCategoryRoute(
                                categoryId: id,
                                categoryTitle: tag,
                                section: state.selectedCategory,
                              ),
                            );
                          },
                          onSlideImageChanged: _syncHeroTone,
                          onSlideCtaTap: (slide) {
                            final type = '${slide['type'] ?? ''}';
                            if (type == 'photoshoot') {
                              context.router.push(
                                PhotoshootRoute(
                                  shootId: '${slide['id'] ?? 'shoot_women_2'}',
                                  initialShoot: slide,
                                ),
                              );
                            } else if (type == 'video') {
                              context.router.push(
                                HomeVideoRoute(videoId: '${slide['id'] ?? 'video_shoot_1'}'),
                              );
                            } else if (type == 'lookbook') {
                              context.router.push(const LookbookRoute());
                            }
                          },
                        );
                      },
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.only(bottom: context.viewPadding.bottom + 116),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Gap(24),
                            HomePhotoshootsSection(
                              photoshoots: photoshoots,
                              onAllShootsTap: () => context.router.push(const LookbookRoute()),
                              onPhotoshootTap: (shoot) => context.router.push(
                                PhotoshootRoute(
                                  shootId: '${shoot['id'] ?? 'shoot_women_2'}',
                                  initialShoot: shoot,
                                ),
                              ),
                            ),
                            const Gap(28),
                            HomeNewArrivalsSection(
                              products: newArrivals,
                              onViewAllTap: () => context.router.push(
                                CatalogCategoryRoute(
                                  categoryId: 'new',
                                  categoryTitle: context.localized.homeNewArrivals,
                                  section: state.selectedCategory,
                                ),
                              ),
                              onProductTap: (product) => context.router.push(
                                ProductDetailRoute(
                                  productId: '${product['id'] ?? 'product'}',
                                  initialProduct: product,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          Positioned(
            top: appBarTotalHeight + 10,
            left: 0,
            right: 0,
            child: ValueListenableBuilder<ImageTone>(
              valueListenable: _heroTone,
              builder: (_, tone, _) {
                return HomeRefreshIndicator(
                  pullOffsetListenable: _pullOffset,
                  isRefreshingListenable: _isRefreshing,
                  triggerOffset: _refreshTriggerOffset,
                  isLightBackground: tone.isTopLight,
                );
              },
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ValueListenableBuilder<ImageTone>(
              valueListenable: _heroTone,
              builder: (_, tone, _) {
                return ValueListenableBuilder<double>(
                  valueListenable: _scrollProgress,
                  builder: (_, progress, _) {
                    final useDarkStatusBar = tone.isTopLight || progress >= 0.5;
                    return AnnotatedRegion<SystemUiOverlayStyle>(
                      value: useDarkStatusBar
                          ? SystemUiOverlayStyle.dark
                          : SystemUiOverlayStyle.light,
                      child: HomeHeroHeader(
                        scrollProgress: progress,
                        isLightBackground: tone.isTopLight,
                        onSearchTap: () {
                          final selected = context.read<HomeCubit>().state.selectedCategory;
                          final initialCategory = selected == 'sale' ? 'women' : selected;
                          context.router.push(HomeSearchRoute(initialCategory: initialCategory));
                        },
                        onProfileTap: () => context.router.push(const ProfileRoute()),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _extractMapList(Object? raw) {
    if (raw is! List) return const [];
    return raw.whereType<Map<String, dynamic>>().toList();
  }
}
