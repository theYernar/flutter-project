import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/feature/app/presentation/widgets/animated_sun_logo.dart';

@RoutePage()
class SplashPage extends StatefulWidget {
  const SplashPage({
    this.duration = const Duration(milliseconds: 2200),
    this.onCompleted,
    super.key,
  });

  final Duration duration;
  final VoidCallback? onCompleted;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with SingleTickerProviderStateMixin {
  late final AnimationController _wordmarkController;
  late final Animation<double> _wordmarkOpacity;
  late final Animation<Offset> _wordmarkSlide;
  Timer? _completionTimer;

  @override
  void initState() {
    super.initState();
    _wordmarkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _wordmarkOpacity = CurvedAnimation(parent: _wordmarkController, curve: Curves.easeOut);
    _wordmarkSlide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _wordmarkController, curve: Curves.easeOutCubic));

    Future<void>.delayed(const Duration(milliseconds: 420), () {
      if (mounted) _wordmarkController.forward();
    });

    if (widget.onCompleted != null) {
      _completionTimer = Timer(widget.duration, () {
        if (mounted) widget.onCompleted!();
      });
    }
  }

  @override
  void dispose() {
    _completionTimer?.cancel();
    _wordmarkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeSearchFill,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AnimatedSunLogo(size: 188),
              const Gap(28),
              FadeTransition(
                opacity: _wordmarkOpacity,
                child: SlideTransition(
                  position: _wordmarkSlide,
                  child: Assets.images.svg.elemento.svg(
                    height: 20,
                    colorFilter: const ColorFilter.mode(AppColors.homeTextPrimary, BlendMode.srcIn),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
