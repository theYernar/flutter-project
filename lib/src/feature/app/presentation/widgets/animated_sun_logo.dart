import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class AnimatedSunLogo extends StatefulWidget {
  const AnimatedSunLogo({this.size = 180, this.color = AppColors.brandBrown, super.key});

  final double size;
  final Color color;

  @override
  State<AnimatedSunLogo> createState() => _AnimatedSunLogoState();
}

class _AnimatedSunLogoState extends State<AnimatedSunLogo> with TickerProviderStateMixin {
  late final AnimationController _introController;
  late final AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _introController = AnimationController(vsync: this, duration: const Duration(milliseconds: 950))
      ..forward();

    _waveController = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400))
      ..repeat();
  }

  @override
  void dispose() {
    _introController.dispose();
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: Listenable.merge([_introController, _waveController]),
        builder: (_, _) {
          return CustomPaint(
            painter: _SunLogoPainter(
              color: widget.color,
              introProgress: _introController.value,
              waveProgress: _waveController.value,
            ),
          );
        },
      ),
    );
  }
}

class _SunRaySpec {
  const _SunRaySpec({required this.length, required this.strokeWidth});

  final double length;
  final double strokeWidth;
}

class _SunLogoPainter extends CustomPainter {
  const _SunLogoPainter({
    required this.color,
    required this.introProgress,
    required this.waveProgress,
  });

  final Color color;
  final double introProgress;
  final double waveProgress;

  /// Exact 36-ray lengths & stroke weights matching `assets/icons/eLogo.svg` (62×62 viewBox).
  static const List<_SunRaySpec> _rays = [
    _SunRaySpec(length: 16.12, strokeWidth: 0.71),
    _SunRaySpec(length: 9.36, strokeWidth: 0.52),
    _SunRaySpec(length: 11.96, strokeWidth: 0.60),
    _SunRaySpec(length: 6.76, strokeWidth: 0.44),
    _SunRaySpec(length: 14.20, strokeWidth: 0.71),
    _SunRaySpec(length: 10.40, strokeWidth: 0.52),
    _SunRaySpec(length: 7.80, strokeWidth: 0.44),
    _SunRaySpec(length: 13.00, strokeWidth: 0.60),
    _SunRaySpec(length: 6.24, strokeWidth: 0.44),
    _SunRaySpec(length: 14.04, strokeWidth: 0.60),
    _SunRaySpec(length: 10.92, strokeWidth: 0.52),
    _SunRaySpec(length: 8.32, strokeWidth: 0.44),
    _SunRaySpec(length: 16.12, strokeWidth: 0.71),
    _SunRaySpec(length: 7.28, strokeWidth: 0.44),
    _SunRaySpec(length: 11.96, strokeWidth: 0.60),
    _SunRaySpec(length: 9.88, strokeWidth: 0.52),
    _SunRaySpec(length: 6.76, strokeWidth: 0.44),
    _SunRaySpec(length: 15.08, strokeWidth: 0.71),
    _SunRaySpec(length: 8.84, strokeWidth: 0.52),
    _SunRaySpec(length: 13.00, strokeWidth: 0.60),
    _SunRaySpec(length: 6.24, strokeWidth: 0.44),
    _SunRaySpec(length: 11.96, strokeWidth: 0.60),
    _SunRaySpec(length: 16.12, strokeWidth: 0.71),
    _SunRaySpec(length: 7.80, strokeWidth: 0.44),
    _SunRaySpec(length: 10.92, strokeWidth: 0.52),
    _SunRaySpec(length: 6.76, strokeWidth: 0.44),
    _SunRaySpec(length: 14.04, strokeWidth: 0.60),
    _SunRaySpec(length: 10.40, strokeWidth: 0.52),
    _SunRaySpec(length: 7.80, strokeWidth: 0.44),
    _SunRaySpec(length: 16.12, strokeWidth: 0.71),
    _SunRaySpec(length: 9.36, strokeWidth: 0.52),
    _SunRaySpec(length: 11.96, strokeWidth: 0.60),
    _SunRaySpec(length: 6.76, strokeWidth: 0.44),
    _SunRaySpec(length: 15.08, strokeWidth: 0.71),
    _SunRaySpec(length: 7.80, strokeWidth: 0.44),
    _SunRaySpec(length: 13.00, strokeWidth: 0.60),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 62.0;
    final center = Offset(size.width / 2, size.height / 2);
    final innerRayRadius = 7.8 * scale;
    final phase = waveProgress * 2 * math.pi;

    // Subtle slow circular rotation of the ray corona while center "E" stays upright.
    final coronaRotation = waveProgress * (2 * math.pi / 36);

    for (var i = 0; i < _rays.length; i++) {
      final ray = _rays[i];
      final angle = -math.pi / 2 + (i * 2 * math.pi / _rays.length) + coronaRotation;

      // Clockwise staggered bloom during splash entrance.
      final rayDelay = (i / _rays.length) * 0.42;
      final rayIntro = ((introProgress - rayDelay) / 0.52).clamp(0.0, 1.0);
      final bloom = Curves.easeOutCubic.transform(rayIntro);
      if (bloom <= 0) continue;

      // Radial equalizer oscillation + circular traveling shimmer.
      final primaryWave = math.sin(angle * 2 - phase);
      final secondaryWave = math.sin(angle * 5 + phase * 2) * 0.42;
      final normalizedWave = ((primaryWave + secondaryWave) / 1.42 + 1) * 0.5;
      final lengthMultiplier = 0.56 + 0.58 * normalizedWave;

      // Subtle circular brightness sweep around the ring.
      final circularGlow = (math.cos(angle - phase) + 1) * 0.5;
      final opacity = (0.58 + 0.42 * circularGlow) * bloom;

      final animatedLength = ray.length * scale * lengthMultiplier * bloom;
      final start = Offset(
        center.dx + math.cos(angle) * innerRayRadius,
        center.dy + math.sin(angle) * innerRayRadius,
      );
      final end = Offset(
        center.dx + math.cos(angle) * (innerRayRadius + animatedLength),
        center.dy + math.sin(angle) * (innerRayRadius + animatedLength),
      );

      final rayPaint = Paint()
        ..color = color.withValues(alpha: opacity.clamp(0.0, 1.0))
        ..strokeWidth = (ray.strokeWidth * scale).clamp(1.0, 3.0)
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;

      canvas.drawLine(start, end, rayPaint);
    }

    // Center circle & crisp "E" monogram from eLogo.svg.
    final emblemProgress = Curves.easeOutCubic.transform((introProgress / 0.5).clamp(0.0, 1.0));
    if (emblemProgress <= 0) return;

    final emblemScale = 0.85 + 0.15 * emblemProgress;
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.scale(emblemScale);

    final ringPaint = Paint()
      ..color = color.withValues(alpha: emblemProgress)
      ..strokeWidth = (0.72 * scale).clamp(1.1, 3.0)
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(Offset.zero, 6.24 * scale, ringPaint);

    // Letter "E" mapped from eLogo.svg coordinates relative to center (49, 41).
    final ePaint = Paint()
      ..color = color.withValues(alpha: emblemProgress)
      ..style = PaintingStyle.fill;

    Rect svgRect(double left, double top, double right, double bottom) {
      return Rect.fromLTRB(
        (left - 49.0) * scale,
        (top - 41.0) * scale,
        (right - 49.0) * scale,
        (bottom - 41.0) * scale,
      );
    }

    canvas.drawRect(svgRect(47.64, 38.50, 48.30, 43.96), ePaint);
    canvas.drawRect(svgRect(48.01, 38.50, 50.76, 39.12), ePaint);
    canvas.drawRect(svgRect(48.01, 40.68, 50.60, 41.30), ePaint);
    canvas.drawRect(svgRect(48.01, 43.33, 50.76, 43.96), ePaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _SunLogoPainter oldDelegate) {
    return oldDelegate.introProgress != introProgress ||
        oldDelegate.waveProgress != waveProgress ||
        oldDelegate.color != color;
  }
}
