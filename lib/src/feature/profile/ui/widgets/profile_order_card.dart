import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class ProfileOrderCard extends StatelessWidget {
  const ProfileOrderCard({required this.order, required this.onTap, super.key});

  final Map<String, dynamic> order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final imageUrl = '${order['image_url'] ?? ''}';
    final statusTitle = '${order['status_title'] ?? ''}';
    final statusSubtitle = '${order['status_subtitle'] ?? ''}';

    return BouncyButton(
      onTap: onTap,
      child: Container(
        width: 244,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.homeBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.profileCardBorder),
        ),
        child: Row(
          children: [
            AppMediaImage(
              imageUrl: imageUrl,
              width: 66,
              height: 82,
              borderRadius: BorderRadius.circular(14),
              alignment: Alignment.topCenter,
            ),
            const Gap(14),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    statusTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.homeTextPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      height: 1.25,
                    ),
                  ),
                  if (statusSubtitle.isNotEmpty) ...[
                    const Gap(4),
                    Text(
                      statusSubtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.homeTextSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        height: 1.25,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
