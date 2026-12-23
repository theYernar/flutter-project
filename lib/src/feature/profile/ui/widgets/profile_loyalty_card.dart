import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class ProfileLoyaltyCard extends StatelessWidget {
  const ProfileLoyaltyCard({required this.loyalty, required this.onTap, super.key});

  final Map<String, dynamic> loyalty;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final clubName = '${loyalty['club_name'] ?? 'Elemento Club'}';
    final tier = '${loyalty['tier'] ?? ''}';
    final bonuses = loyalty['bonuses'] as num? ?? 0;
    final nextTierRemaining = loyalty['next_tier_remaining'] as num? ?? 0;
    final currency = '${loyalty['currency'] ?? '₸'}';
    final backgroundUrl = '${loyalty['background_url'] ?? ''}';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: BouncyButton(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: SizedBox(
            width: double.infinity,
            height: 204,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AppMediaImage(imageUrl: backgroundUrl, width: double.infinity, height: 204),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.36),
                        Colors.black.withValues(alpha: 0.56),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            clubName,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.92),
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          if (tier.isNotEmpty)
                            Text(
                              tier,
                              style: const TextStyle(
                                color: AppColors.profileGold,
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        bonuses.thousandFormat(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 40,
                          fontWeight: FontWeight.w300,
                          height: 1.05,
                        ),
                      ),
                      const Gap(6),
                      Text(
                        bonuses <= 0 && nextTierRemaining <= 0
                            ? context.localized.profileBonusesEmptySubtitle
                            : context.localized.profileBonusesSubtitle(
                                nextTierRemaining.thousandFormat(),
                                currency,
                              ),
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          height: 1.25,
                        ),
                      ),
                    ],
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
