import 'dart:async';
import 'dart:ui' as ui;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/painting.dart';

/// Perceived brightness analysis for top and bottom regions of an image.
class ImageTone {
  const ImageTone({required this.isTopLight, required this.isBottomLight});

  static const ImageTone dark = ImageTone(isTopLight: false, isBottomLight: false);
  static const ImageTone light = ImageTone(isTopLight: true, isBottomLight: true);

  final bool isTopLight;
  final bool isBottomLight;
}

const double _kLightLuminanceThreshold = 0.72;
final Map<String, ImageTone> _imageToneCache = <String, ImageTone>{};

ImageTone? getCachedImageTone(String imageUrl) => _imageToneCache[imageUrl];

/// Computes perceived luminance (ITU-R BT.709) of top and bottom zones of an
/// image so overlaid text, icons, and chips automatically choose contrasting
/// light or dark foreground colors.
Future<ImageTone> analyzeImageTone(String imageUrl) async {
  if (imageUrl.isEmpty) return ImageTone.light;

  final cached = _imageToneCache[imageUrl];
  if (cached != null) return cached;

  try {
    final isNetwork = imageUrl.startsWith('http://') || imageUrl.startsWith('https://');
    final ImageProvider baseProvider = isNetwork
        ? CachedNetworkImageProvider(imageUrl)
        : AssetImage(imageUrl);

    final resizedProvider = ResizeImage(baseProvider, width: 32, height: 48);
    final image = await _resolveImage(resizedProvider);
    if (image == null) return ImageTone.light;

    final byteData = await image.toByteData();
    if (byteData == null) return ImageTone.dark;

    final tone = _computeTone(
      bytes: byteData.buffer.asUint8List(),
      width: image.width,
      height: image.height,
    );
    _imageToneCache[imageUrl] = tone;
    return tone;
  } on Object {
    return ImageTone.light;
  }
}

Future<ui.Image?> _resolveImage(ImageProvider provider) {
  final completer = Completer<ui.Image?>();
  final stream = provider.resolve(ImageConfiguration.empty);
  late final ImageStreamListener listener;

  listener = ImageStreamListener(
    (info, _) {
      stream.removeListener(listener);
      if (!completer.isCompleted) {
        completer.complete(info.image);
      }
    },
    onError: (_, _) {
      stream.removeListener(listener);
      if (!completer.isCompleted) {
        completer.complete(null);
      }
    },
  );

  stream.addListener(listener);
  return completer.future;
}

ImageTone _computeTone({required List<int> bytes, required int width, required int height}) {
  if (width <= 0 || height <= 0) return ImageTone.dark;

  final topEndY = (height * 0.30).round().clamp(1, height);
  final bottomStartY = (height * 0.58).round().clamp(0, height - 1);

  final topLuminance = _regionLuminance(bytes: bytes, width: width, startY: 0, endY: topEndY);
  final bottomLuminance = _regionLuminance(
    bytes: bytes,
    width: width,
    startY: bottomStartY,
    endY: height,
  );

  return ImageTone(
    isTopLight: topLuminance > _kLightLuminanceThreshold,
    isBottomLight: bottomLuminance > _kLightLuminanceThreshold,
  );
}

double _regionLuminance({
  required List<int> bytes,
  required int width,
  required int startY,
  required int endY,
}) {
  var totalLuminance = 0.0;
  var sampleCount = 0;

  for (var y = startY; y < endY; y++) {
    for (var x = 0; x < width; x++) {
      final offset = (y * width + x) * 4;
      if (offset + 3 >= bytes.length) continue;

      final alpha = bytes[offset + 3] / 255.0;
      // Blend transparent pixels against white background.
      final r = (bytes[offset] / 255.0) * alpha + (1.0 - alpha);
      final g = (bytes[offset + 1] / 255.0) * alpha + (1.0 - alpha);
      final b = (bytes[offset + 2] / 255.0) * alpha + (1.0 - alpha);

      totalLuminance += 0.2126 * r + 0.7152 * g + 0.0722 * b;
      sampleCount++;
    }
  }

  if (sampleCount == 0) return 0.0;
  return totalLuminance / sampleCount;
}
