import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_radio_option_card.dart';

class SettingsLanguageSheet extends StatefulWidget {
  const SettingsLanguageSheet({required this.initialLanguageCode, super.key});

  final String initialLanguageCode;

  static Future<String?> show(BuildContext context, {required String initialLanguageCode}) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.homeBg,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => SettingsLanguageSheet(initialLanguageCode: initialLanguageCode),
    );
  }

  static String displayNameForCode(String code) => switch (code) {
    'kk' => 'Қазақша',
    'en' => 'English',
    _ => 'Русский',
  };

  @override
  State<SettingsLanguageSheet> createState() => _SettingsLanguageSheetState();
}

class _SettingsLanguageSheetState extends State<SettingsLanguageSheet> {
  late String _selectedCode;

  @override
  void initState() {
    super.initState();
    _selectedCode = widget.initialLanguageCode;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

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
          const Gap(20),
          Text(
            l10n.settingsLanguageSheetTitle,
            style: AppTextStyles.fs24w400.copyWith(color: AppColors.black),
          ),
          const Gap(18),
          ProfileRadioOptionCard(
            title: 'Қазақша',
            isSelected: _selectedCode == 'kk',
            onTap: () => setState(() => _selectedCode = 'kk'),
          ),
          const Gap(10),
          ProfileRadioOptionCard(
            title: 'Русский',
            isSelected: _selectedCode == 'ru',
            onTap: () => setState(() => _selectedCode = 'ru'),
          ),
          const Gap(10),
          ProfileRadioOptionCard(
            title: 'English',
            isSelected: _selectedCode == 'en',
            onTap: () => setState(() => _selectedCode = 'en'),
          ),
          const Gap(20),
          BouncyButton(
            onTap: () {
              HapticFeedback.mediumImpact();
              Navigator.of(context).pop(_selectedCode);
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
                l10n.checkoutSave,
                style: AppTextStyles.fs16w500.copyWith(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
