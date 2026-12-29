import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class OrderDetailActionBar extends StatelessWidget {
  const OrderDetailActionBar({
    required this.secondaryLabel,
    required this.primaryLabel,
    required this.onSecondaryTap,
    required this.onPrimaryTap,
    this.isSecondaryLoading = false,
    super.key,
  });

  final String secondaryLabel;
  final String primaryLabel;
  final VoidCallback onSecondaryTap;
  final VoidCallback onPrimaryTap;
  final bool isSecondaryLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.homeBg,
        border: Border(top: BorderSide(color: AppColors.profileDivider)),
      ),
      padding: EdgeInsets.fromLTRB(
        AppSizes.pagePadding,
        12,
        AppSizes.pagePadding,
        context.viewPadding.bottom + 14,
      ),
      child: Row(
        children: [
          Expanded(
            child: BouncyButton(
              onTap: () {
                if (isSecondaryLoading) return;
                HapticFeedback.selectionClick();
                onSecondaryTap();
              },
              child: Container(
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.homeBg,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: AppColors.black, width: 1.2),
                ),
                alignment: Alignment.center,
                child: isSecondaryLoading
                    ? const CupertinoActivityIndicator(color: AppColors.black)
                    : Text(
                        secondaryLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.fs15w500.copyWith(color: AppColors.black),
                      ),
              ),
            ),
          ),
          const Gap(AppGaps.md),
          Expanded(
            child: BouncyButton(
              onTap: () {
                HapticFeedback.mediumImpact();
                onPrimaryTap();
              },
              child: Container(
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.black,
                  borderRadius: BorderRadius.circular(100),
                ),
                alignment: Alignment.center,
                child: Text(
                  primaryLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.fs15w500.copyWith(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
