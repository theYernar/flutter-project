import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class LookbookCard extends StatelessWidget {
  const LookbookCard({
    required this.look,
    required this.index,
    required this.totalCount,
    required this.onBuyLookTap,
    required this.onTryAiTap,
    super.key,
  });

  final Map<String, dynamic> look;
  final int index;
  final int totalCount;
  final VoidCallback onBuyLookTap;
  final VoidCallback onTryAiTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final imageUrl = '${look['image_url'] ?? ''}';
    final title = '${look['title'] ?? ''}';
    final summary = '${look['items_summary'] ?? ''}';
    final price = (look['price'] as num?) ?? 0;
    final currency = '${look['currency'] ?? '₸'}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onBuyLookTap,
          child: Stack(
            children: [
              AspectRatio(
                aspectRatio: 0.72,
                child: AppMediaImage(
                  imageUrl: imageUrl,
                  width: double.infinity,
                  borderRadius: BorderRadius.circular(20),
                  alignment: Alignment.topCenter,
                ),
              ),
              Positioned(
                top: 14,
                left: 14,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    '${index + 1} / $totalCount',
                    style: const TextStyle(
                      color: AppColors.homeTextPrimary,
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const Gap(14),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.homeTextPrimary,
                      fontSize: 17,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  if (summary.isNotEmpty) ...[
                    const Gap(3),
                    Text(
                      '$summary · ${price.thousandFormat()} $currency',
                      style: const TextStyle(
                        color: AppColors.homeTextSecondary,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        const Gap(12),
        Row(
          children: [
            Expanded(
              child: BouncyButton(
                onTap: () {
                  HapticFeedback.mediumImpact();
                  onBuyLookTap();
                },
                child: Container(
                  height: 46,
                  decoration: BoxDecoration(
                    color: AppColors.black,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    l10n.lookbookBuyLook,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
            const Gap(10),
            Expanded(
              child: BouncyButton(
                onTap: () {
                  HapticFeedback.selectionClick();
                  onTryAiTap();
                },
                child: Container(
                  height: 46,
                  decoration: BoxDecoration(
                    color: AppColors.homeBg,
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(color: AppColors.homeSearchChipBorder),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.auto_awesome_outlined,
                        size: 16,
                        color: AppColors.brandBrown,
                      ),
                      const Gap(6),
                      Text(
                        l10n.lookbookTryAi,
                        style: const TextStyle(
                          color: AppColors.homeTextPrimary,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
