import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class OrderReviewStarBar extends StatelessWidget {
  const OrderReviewStarBar({required this.rating, required this.onRatingSelected, super.key});

  final int rating;
  final ValueChanged<int> onRatingSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 1; i <= 5; i++) ...[
          if (i > 1) const Gap(AppGaps.sm),
          BouncyButton(
            onTap: () {
              HapticFeedback.selectionClick();
              onRatingSelected(i);
            },
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: Icon(
                i <= rating ? Icons.star_rounded : Icons.star_outline_rounded,
                size: 40,
                color: AppColors.brandBrown,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
