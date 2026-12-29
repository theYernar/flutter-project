import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class ProfileContactItem {
  const ProfileContactItem({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;
}

class ProfileContactSheet extends StatefulWidget {
  const ProfileContactSheet({required this.title, required this.items, super.key});

  final String title;
  final List<ProfileContactItem> items;

  static Future<void> show(
    BuildContext context, {
    required String title,
    required List<ProfileContactItem> items,
  }) {
    if (items.isEmpty) return Future<void>.value();
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.homeBg,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ProfileContactSheet(title: title, items: items),
    );
  }

  @override
  State<ProfileContactSheet> createState() => _ProfileContactSheetState();
}

class _ProfileContactSheetState extends State<ProfileContactSheet> {
  String? _copiedValue;

  Future<void> _copyValue(String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    HapticFeedback.selectionClick();
    if (!mounted) return;
    setState(() => _copiedValue = value);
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
          const Gap(14),
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.title,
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
          const Gap(12),
          for (var i = 0; i < widget.items.length; i++) ...[
            if (i > 0) const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
            _ProfileContactRow(
              item: widget.items[i],
              isCopied: _copiedValue == widget.items[i].value,
              copiedLabel: l10n.contactCopied,
              onCopyTap: () => _copyValue(widget.items[i].value),
            ),
          ],
        ],
      ),
    );
  }
}

class _ProfileContactRow extends StatelessWidget {
  const _ProfileContactRow({
    required this.item,
    required this.isCopied,
    required this.copiedLabel,
    required this.onCopyTap,
  });

  final ProfileContactItem item;
  final bool isCopied;
  final String copiedLabel;
  final VoidCallback onCopyTap;

  @override
  Widget build(BuildContext context) {
    return BouncyButton(
      onTap: onCopyTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Icon(item.icon, size: 20, color: AppColors.homeTextPrimary),
            const Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.label,
                    style: AppTextStyles.fs12w400.copyWith(color: AppColors.homeTextSecondary),
                  ),
                  const Gap(2),
                  Text(
                    item.value,
                    style: AppTextStyles.fs15w400.copyWith(color: AppColors.homeTextPrimary),
                  ),
                ],
              ),
            ),
            const Gap(8),
            if (isCopied)
              Text(copiedLabel, style: AppTextStyles.fs13w500.copyWith(color: AppColors.brandBrown))
            else
              const Icon(Icons.copy_rounded, size: 18, color: AppColors.homeActionLink),
          ],
        ),
      ),
    );
  }
}
