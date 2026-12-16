import 'package:flutter/material.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class HomeHeroHeader extends StatelessWidget {
  const HomeHeroHeader({
    required this.onSearchTap,
    required this.onProfileTap,
    this.scrollProgress = 0,
    this.isLightBackground = false,
    super.key,
  });

  static const double height = 52;

  final VoidCallback onSearchTap;
  final VoidCallback onProfileTap;
  final double scrollProgress;
  final bool isLightBackground;

  @override
  Widget build(BuildContext context) {
    final t = scrollProgress.clamp(0.0, 1.0);
    final baseForeground = isLightBackground ? AppColors.homeTextPrimary : Colors.white;
    final foregroundColor =
        Color.lerp(baseForeground, AppColors.homeTextPrimary, t) ?? baseForeground;
    final backgroundColor = AppColors.homeBg.withValues(alpha: 0.96 * t);
    final borderColor = Colors.black.withValues(alpha: 0.06 * t);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border(bottom: BorderSide(color: borderColor)),
      ),
      child: Padding(
        padding: EdgeInsets.only(top: context.viewPadding.top),
        child: SizedBox(
          height: height,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BouncyButton(
                  onTap: onSearchTap,
                  child: SizedBox(
                    width: 36,
                    height: 36,
                    child: Center(
                      child: Assets.icons.search.svg(
                        width: 24,
                        height: 24,
                        colorFilter: ColorFilter.mode(foregroundColor, BlendMode.srcIn),
                      ),
                    ),
                  ),
                ),
                Assets.images.svg.elemento.svg(
                  height: 20,
                  colorFilter: ColorFilter.mode(foregroundColor, BlendMode.srcIn),
                ),
                BouncyButton(
                  onTap: onProfileTap,
                  child: SizedBox(
                    width: 36,
                    height: 36,
                    child: Center(
                      child: Assets.icons.profile.svg(
                        width: 24,
                        height: 24,
                        colorFilter: ColorFilter.mode(foregroundColor, BlendMode.srcIn),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
