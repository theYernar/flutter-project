import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class SelectionOnboardingView extends StatelessWidget {
  const SelectionOnboardingView({
    required this.imageUrl,
    required this.onCreateLookTap,
    required this.onTryOnModelTap,
    super.key,
  });

  final String imageUrl;
  final VoidCallback onCreateLookTap;
  final VoidCallback onTryOnModelTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16, 4, 16, context.viewPadding.bottom + 116),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 0.94,
                child: AppMediaImage(
                  imageUrl: imageUrl,
                  width: double.infinity,
                  borderRadius: BorderRadius.circular(20),
                  alignment: Alignment.topCenter,
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.auto_awesome_outlined,
                        size: 15,
                        color: AppColors.homeTextPrimary,
                      ),
                      const Gap(6),
                      Text(
                        l10n.selectionAiTryOnBadge,
                        style: const TextStyle(
                          color: AppColors.homeTextPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const Gap(20),
          Text(
            l10n.selectionOnboardingTitle,
            style: const TextStyle(
              color: AppColors.homeTextPrimary,
              fontSize: 28,
              fontWeight: FontWeight.w300,
              height: 1.18,
            ),
          ),
          const Gap(8),
          Text(
            l10n.selectionOnboardingSubtitle,
            style: const TextStyle(
              color: AppColors.homeTextSecondary,
              fontSize: 14.5,
              fontWeight: FontWeight.w400,
              height: 1.45,
            ),
          ),
          const Gap(22),
          BouncyButton(
            onTap: () {
              HapticFeedback.mediumImpact();
              onCreateLookTap();
            },
            child: Container(
              width: double.infinity,
              height: 54,
              decoration: BoxDecoration(
                color: AppColors.black,
                borderRadius: BorderRadius.circular(100),
              ),
              alignment: Alignment.center,
              child: Text(
                l10n.selectionCreateLook,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const Gap(16),
          Center(
            child: BouncyButton(
              onTap: () {
                HapticFeedback.selectionClick();
                onTryOnModelTap();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Text(
                  l10n.selectionTryOnModel,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.homeActionLink,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.homeActionLink,
                  ),
                ),
              ),
            ),
          ),
          const Gap(10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock_outline_rounded, size: 14, color: AppColors.homeTextSecondary),
              const Gap(6),
              Text(
                l10n.selectionPhotoPrivacy,
                style: const TextStyle(
                  color: AppColors.homeTextSecondary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
