import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class HomeMediaImage extends StatelessWidget {
  const HomeMediaImage({
    required this.imageUrl,
    this.width,
    this.height,
    this.borderRadius = BorderRadius.zero,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    super.key,
  });

  final String imageUrl;
  final double? width;
  final double? height;
  final BorderRadius borderRadius;
  final BoxFit fit;
  final Alignment alignment;

  bool get _isNetworkUrl => imageUrl.startsWith('http://') || imageUrl.startsWith('https://');

  @override
  Widget build(BuildContext context) {
    final Widget image;

    if (imageUrl.isEmpty) {
      image = const _MediaPlaceholder();
    } else if (_isNetworkUrl) {
      image = CachedNetworkImage(
        imageUrl: imageUrl,
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        placeholder: (_, _) => const _MediaPlaceholder(),
        errorWidget: (_, _, _) => const _MediaPlaceholder(showIcon: true),
      );
    } else {
      image = Image.asset(
        imageUrl,
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        errorBuilder: (_, _, _) => const _MediaPlaceholder(showIcon: true),
      );
    }

    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(
        width: width,
        height: height,
        child: ColoredBox(color: AppColors.homeCardBg, child: image),
      ),
    );
  }
}

class _MediaPlaceholder extends StatelessWidget {
  const _MediaPlaceholder({this.showIcon = false});

  final bool showIcon;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.homeCardBg,
      child: showIcon
          ? const Center(
              child: Icon(Icons.image_outlined, color: AppColors.homeTextSecondary, size: 28),
            )
          : const SizedBox.expand(),
    );
  }
}
