import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/home/bloc/photoshoot_cubit.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_failure_view.dart';
import 'package:sartoria/src/feature/home/ui/widgets/photoshoot_gallery_grid.dart';
import 'package:sartoria/src/feature/home/ui/widgets/photoshoot_hero_sliver.dart';

@RoutePage()
class PhotoshootPage extends StatelessWidget implements AutoRouteWrapper {
  const PhotoshootPage({required this.shootId, this.initialShoot, super.key});

  final String shootId;
  final Map<String, dynamic>? initialShoot;

  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              PhotoshootCubit(repository: context.repository.homeRepository, shootId: shootId)
                ..loadPhotoshoot(),
        ),
      ],
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return _PhotoshootPageContent(initialShoot: initialShoot);
  }
}

class _PhotoshootPageContent extends StatefulWidget {
  const _PhotoshootPageContent({this.initialShoot});

  final Map<String, dynamic>? initialShoot;

  @override
  State<_PhotoshootPageContent> createState() => _PhotoshootPageContentState();
}

class _PhotoshootPageContentState extends State<_PhotoshootPageContent> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _collapseProgress = ValueNotifier<double>(0);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  void _handleScroll() {
    if (!mounted || !_scrollController.hasClients) return;
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _updateProgress());
      return;
    }
    _updateProgress();
  }

  void _updateProgress() {
    if (!mounted || !_scrollController.hasClients) return;
    final heroHeight = PhotoshootHeroSliver.resolvedHeight(context);
    final collapsedHeight = context.viewPadding.top + kToolbarHeight;
    final fadeStart = heroHeight - collapsedHeight - 60;
    final nextProgress = ((_scrollController.offset - fadeStart) / 60).clamp(0.0, 1.0);
    if ((_collapseProgress.value - nextProgress).abs() >= 0.01) {
      _collapseProgress.value = nextProgress;
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    _collapseProgress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.homeBg,
      body: BlocBuilder<PhotoshootCubit, PhotoshootState>(
        builder: (context, state) {
          final fallback = widget.initialShoot;

          return state.maybeWhen(
            loading: () => fallback != null
                ? _PhotoshootScrollBody(
                    data: fallback,
                    scrollController: _scrollController,
                    collapseProgress: _collapseProgress,
                  )
                : const Center(child: CupertinoActivityIndicator()),
            failure: (message) => HomeFailureView(
              message: message,
              onRetry: () => context.read<PhotoshootCubit>().loadPhotoshoot(),
            ),
            success: (data) => _PhotoshootScrollBody(
              data: data,
              scrollController: _scrollController,
              collapseProgress: _collapseProgress,
            ),
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _PhotoshootScrollBody extends StatelessWidget {
  const _PhotoshootScrollBody({
    required this.data,
    required this.scrollController,
    required this.collapseProgress,
  });

  final Map<String, dynamic> data;
  final ScrollController scrollController;
  final ValueNotifier<double> collapseProgress;

  @override
  Widget build(BuildContext context) {
    final coverUrl = '${data['cover_image_url'] ?? data['image_url'] ?? ''}';
    final eyebrow = '${data['eyebrow'] ?? data['subtitle'] ?? ''}';
    final title = '${data['title'] ?? ''}';
    final meta = '${data['meta'] ?? ''}';
    final description = '${data['description'] ?? ''}';
    final videoId = '${data['video_id'] ?? ''}';
    final videoPreviewUrl = data['video_preview_url'] as String?;
    final videoDuration = data['video_duration'] as String?;
    final frames = (data['frames'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    final products = (data['products'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();

    return CustomScrollView(
      controller: scrollController,
      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      slivers: [
        PhotoshootHeroSliver(
          imageUrl: coverUrl,
          eyebrow: eyebrow,
          title: title,
          meta: meta,
          collapseProgressListenable: collapseProgress,
          onBackTap: () => context.router.maybePop(),
          onShareTap: () {},
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(bottom: context.viewPadding.bottom + 36),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (description.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
                    child: Text(
                      description,
                      style: const TextStyle(
                        color: AppColors.homeTextPrimary,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                      ),
                    ),
                  ),
                PhotoshootGalleryGrid(
                  frames: frames,
                  products: products,
                  videoPreviewUrl: videoPreviewUrl,
                  videoDuration: videoDuration,
                  onWatchVideoTap: videoId.isNotEmpty
                      ? () => context.router.push(HomeVideoRoute(videoId: videoId))
                      : null,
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
  }
}
