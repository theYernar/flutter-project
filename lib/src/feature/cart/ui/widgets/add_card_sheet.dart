import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_labeled_input.dart';

class AddCardSheet extends StatefulWidget {
  const AddCardSheet({super.key});

  static Future<Map<String, dynamic>?> show(BuildContext context) {
    return showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.homeBg,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const AddCardSheet(),
    );
  }

  @override
  State<AddCardSheet> createState() => _AddCardSheetState();
}

class _AddCardSheetState extends State<AddCardSheet> {
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();

  bool get _canSubmit {
    final digits = _numberController.text.replaceAll(RegExp(r'\D'), '');
    final expiryDigits = _expiryController.text.replaceAll(RegExp(r'\D'), '');
    final cvvDigits = _cvvController.text.replaceAll(RegExp(r'\D'), '');
    return digits.length >= 12 && expiryDigits.length >= 4 && cvvDigits.length >= 3;
  }

  void _submit() {
    if (!_canSubmit) return;
    HapticFeedback.mediumImpact();
    final digits = _numberController.text.replaceAll(RegExp(r'\D'), '');
    final last4 = digits.substring(digits.length - 4);
    final brand = digits.startsWith('4') ? 'visa' : 'mastercard';
    final rawExpiry = _expiryController.text.replaceAll(RegExp(r'\D'), '');
    final expiry = rawExpiry.length >= 4
        ? '${rawExpiry.substring(0, 2)}/${rawExpiry.substring(2, 4)}'
        : _expiryController.text.trim();

    Navigator.of(context).pop<Map<String, dynamic>>({
      'id': 'card_${DateTime.now().millisecondsSinceEpoch}',
      'brand': brand,
      'last4': last4,
      'expiry': expiry,
      'is_primary': false,
    });
  }

  @override
  void dispose() {
    _numberController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        10,
        16,
        context.viewInsets.bottom + context.viewPadding.bottom + 16,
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.paymentAddCard,
                style: const TextStyle(
                  color: AppColors.homeTextPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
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
          CheckoutLabeledInput(
            label: l10n.paymentCardNumberLabel,
            controller: _numberController,
            hintText: '0000 0000 0000 0000',
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            onChanged: (_) => setState(() {}),
          ),
          const Gap(12),
          Row(
            children: [
              Expanded(
                child: CheckoutLabeledInput(
                  label: l10n.paymentCardExpiryLabel,
                  controller: _expiryController,
                  hintText: 'MM/YY',
                  keyboardType: TextInputType.datetime,
                  textInputAction: TextInputAction.next,
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const Gap(12),
              Expanded(
                child: CheckoutLabeledInput(
                  label: l10n.paymentCardCvvLabel,
                  controller: _cvvController,
                  hintText: '•••',
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ],
          ),
          const Gap(18),
          BouncyButton(
            onTap: _submit,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              width: double.infinity,
              height: 52,
              decoration: BoxDecoration(
                color: _canSubmit ? AppColors.black : const Color(0xFFE0DDD8),
                borderRadius: BorderRadius.circular(100),
              ),
              alignment: Alignment.center,
              child: Text(
                l10n.checkoutSave,
                style: TextStyle(
                  color: _canSubmit ? Colors.white : AppColors.homeTextSecondary,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
