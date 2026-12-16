import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class HomeVideoSideActions extends StatelessWidget {
  const HomeVideoSideActions({
    required this.isLiked,
    required this.likesCount,
    required this.onLikeTap,
    required this.onShareTap,
    super.key,
  });

  final bool isLiked;
  final int likesCount;
  final VoidCallback onLikeTap;
  final VoidCallback onShareTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        BouncyButton(
          onTap: () {
            HapticFeedback.selectionClick();
            onLikeTap();
          },
          child: Column(
            children: [
              Icon(
                isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                color: isLiked ? AppColors.saleAccent : Colors.white,
                size: 26,
              ),
              const Gap(4),
              Text(
                '$likesCount',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        const Gap(20),
        BouncyButton(
          onTap: () {
            HapticFeedback.selectionClick();
            onShareTap();
          },
          child: const SizedBox(
            width: 40,
            height: 40,
            child: Center(child: Icon(Icons.ios_share_rounded, color: Colors.white, size: 24)),
          ),
        ),
      ],
    );
  }
}
