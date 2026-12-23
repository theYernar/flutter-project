import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class AuthLegalSheet extends StatelessWidget {
  const AuthLegalSheet({required this.title, required this.body, super.key});

  final String title;
  final String body;

  static Future<void> show(BuildContext context, {required String title, required String body}) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.homeBg,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => AuthLegalSheet(title: title, body: body),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSizes.pagePadding,
        10,
        AppSizes.pagePadding,
        context.viewPadding.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.homeSearchChipBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const Gap(14),
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.fs20w400.copyWith(color: AppColors.homeTextPrimary),
                ),
              ),
              BouncyButton(
                onTap: () => Navigator.of(context).pop(),
                child: const SizedBox(
                  width: 36,
                  height: 36,
                  child: Center(
                    child: Icon(Icons.close_rounded, color: AppColors.homeTextPrimary, size: 22),
                  ),
                ),
              ),
            ],
          ),
          const Gap(14),
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: context.screenSize.height * 0.55),
            child: SingleChildScrollView(
              child: Text(
                body,
                style: AppTextStyles.fs15w400.copyWith(
                  color: AppColors.homeTextPrimary,
                  height: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
