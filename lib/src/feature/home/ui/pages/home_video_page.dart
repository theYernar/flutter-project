import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/home/bloc/home_video_cubit.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_failure_view.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_video_product_strip.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_video_side_actions.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_video_top_bar.dart';

@RoutePage()
class HomeVideoPage extends StatelessWidget implements AutoRouteWrapper {
  const HomeVideoPage({required this.videoId, super.key});

  final String videoId;

  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              HomeVideoCubit(repository: context.repository.homeRepository, videoId: videoId)
                ..loadVideo(),
        ),
      ],
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return const _HomeVideoPageContent();
  }
}

class _HomeVideoPageContent extends StatefulWidget {
  const _HomeVideoPageContent();

  @override
  State<_HomeVideoPageContent> createState() => _HomeVideoPageContentState();
}

class _HomeVideoPageContentState extends State<_HomeVideoPageContent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _playbackController;
  bool _isPaused = false;
  int _durationSeconds = 8;

  @override
  void initState() {
    super.initState();
    _playbackController = AnimationController(
      vsync: this,
      duration: Duration(seconds: _durationSeconds),
    )..repeat();
  }

  void _syncDuration(int seconds) {
    if (seconds <= 0 || seconds == _durationSeconds) return;
    _durationSeconds = seconds;
    _playbackController.duration = Duration(seconds: seconds);
    if (!_isPaused) {
      _playbackController.repeat();
    }
  }

  void _togglePlayPause() {
    HapticFeedback.selectionClick();
    setState(() {
      _isPaused = !_isPaused;
      if (_isPaused) {
        _playbackController.stop();
      } else {
        _playbackController.repeat();
      }
    });
  }

  String _formatSeconds(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    _playbackController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: BlocConsumer<HomeVideoCubit, HomeVideoState>(
          listener: (_, state) {
            final duration = state.data?['duration_seconds'] as int?;
            if (duration != null) _syncDuration(duration);
          },
          builder: (context, state) {
            final data = state.data;

            if (data == null) {
              if (state.failureMessage != null) {
                return HomeFailureView(
                  message: state.failureMessage!,
                  onRetry: () => context.read<HomeVideoCubit>().loadVideo(),
                );
              }
              return const Center(child: CupertinoActivityIndicator(color: Colors.white));
            }

            final cubit = context.read<HomeVideoCubit>();
            final title = '${data['title'] ?? ''}';
            final caption = '${data['caption'] ?? ''}';
            final posterUrl = '${data['poster_url'] ?? ''}';
            final products = (data['products'] as List<dynamic>? ?? const [])
                .whereType<Map<String, dynamic>>()
                .toList();

            return Stack(
              fit: StackFit.expand,
              children: [
                GestureDetector(
                  onTap: _togglePlayPause,
                  child: AnimatedBuilder(
                    animation: _playbackController,
                    builder: (_, child) {
                      final scale = 1.0 + (_playbackController.value * 0.05);
                      return Transform.scale(scale: scale, child: child);
                    },
                    child: AppMediaImage(
                      imageUrl: posterUrl,
                      width: double.infinity,
                      height: double.infinity,
                      alignment: Alignment.topCenter,
                    ),
                  ),
                ),
                IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: const [0.0, 0.22, 0.56, 1.0],
                        colors: [
                          Colors.black.withValues(alpha: 0.48),
                          Colors.transparent,
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.78),
                        ],
                      ),
                    ),
                  ),
                ),
                if (_isPaused)
                  IgnorePointer(
                    child: Center(
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.45),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 36),
                      ),
                    ),
                  ),
                SafeArea(
                  child: Column(
                    children: [
                      HomeVideoTopBar(
                        title: title,
                        isMuted: state.isMuted,
                        onCloseTap: () => context.router.maybePop(),
                        onMuteTap: cubit.toggleMute,
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(right: 14, bottom: 20),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: HomeVideoSideActions(
                            isLiked: state.isLiked,
                            likesCount: state.likesCount,
                            onLikeTap: cubit.toggleLike,
                            onShareTap: () {},
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (caption.isNotEmpty)
                              Text(
                                caption,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            const Gap(12),
                            AnimatedBuilder(
                              animation: _playbackController,
                              builder: (_, _) {
                                final progress = _playbackController.value;
                                final elapsed = (progress * _durationSeconds).floor();

                                return Column(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(2),
                                      child: LinearProgressIndicator(
                                        value: progress,
                                        minHeight: 2.5,
                                        backgroundColor: Colors.white.withValues(alpha: 0.35),
                                        valueColor: const AlwaysStoppedAnimation<Color>(
                                          Colors.white,
                                        ),
                                      ),
                                    ),
                                    const Gap(8),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          _formatSeconds(elapsed),
                                          style: TextStyle(
                                            color: Colors.white.withValues(alpha: 0.8),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        Text(
                                          _formatSeconds(_durationSeconds),
                                          style: TextStyle(
                                            color: Colors.white.withValues(alpha: 0.8),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const Gap(14),
                      HomeVideoProductStrip(
                        products: products,
                        onProductTap: (product) => context.router.push(
                          ProductDetailRoute(
                            productId: '${product['id'] ?? 'product'}',
                            initialProduct: product,
                          ),
                        ),
                      ),
                      const Gap(16),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
