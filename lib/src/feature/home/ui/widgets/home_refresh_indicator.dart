import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class HomeRefreshIndicator extends StatelessWidget {
  const HomeRefreshIndicator({
    required this.pullOffsetListenable,
    required this.isRefreshingListenable,
    required this.triggerOffset,
    this.isLightBackground = false,
    super.key,
  });

  final ValueListenable<double> pullOffsetListenable;
  final ValueListenable<bool> isRefreshingListenable;
  final double triggerOffset;
  final bool isLightBackground;

  @override
  Widget build(BuildContext context) {
    final spinnerColor = isLightBackground ? AppColors.homeTextPrimary : Colors.white;
    final badgeBg = isLightBackground
        ? Colors.white.withValues(alpha: 0.88)
        : Colors.black.withValues(alpha: 0.3);

    return ValueListenableBuilder<bool>(
      valueListenable: isRefreshingListenable,
      builder: (_, isRefreshing, _) {
        return ValueListenableBuilder<double>(
          valueListenable: pullOffsetListenable,
          builder: (_, pullOffset, _) {
            if (!isRefreshing && pullOffset <= 8) {
              return const SizedBox.shrink();
            }

            final progress = isRefreshing
                ? 1.0
                : ((pullOffset - 8) / (triggerOffset - 8)).clamp(0.0, 1.0);

            return IgnorePointer(
              child: Center(
                child: Opacity(
                  opacity: progress,
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: badgeBg,
                      shape: BoxShape.circle,
                      boxShadow: isLightBackground
                          ? [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.08),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                    alignment: Alignment.center,
                    child: isRefreshing
                        ? CupertinoActivityIndicator(color: spinnerColor)
                        : CupertinoActivityIndicator.partiallyRevealed(
                            color: spinnerColor,
                            progress: progress,
                          ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
