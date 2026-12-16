import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/bank_card_preview.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_header.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_labeled_input.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_sticky_action_bar.dart';

@RoutePage()
class AddCardPage extends StatefulWidget {
  const AddCardPage({super.key});

  @override
  State<AddCardPage> createState() => _AddCardPageState();
}

class _AddCardPageState extends State<AddCardPage> {
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvcController = TextEditingController();
  bool _saveCard = true;

  bool get _canSubmit {
    final numberDigits = _numberController.text.replaceAll(RegExp(r'\D'), '');
    final expiryDigits = _expiryController.text.replaceAll(RegExp(r'\D'), '');
    final cvcDigits = _cvcController.text.replaceAll(RegExp(r'\D'), '');
    return numberDigits.length >= 16 && expiryDigits.length >= 4 && cvcDigits.length >= 3;
  }

  void _onSubmit() {
    if (!_canSubmit) return;
    final digits = _numberController.text.replaceAll(RegExp(r'\D'), '');
    final last4 = digits.substring(digits.length - 4);
    final brand = digits.startsWith('4') ? 'visa' : 'mastercard';

    context.router.maybePop<Map<String, dynamic>>({
      'id': 'card_${DateTime.now().millisecondsSinceEpoch}',
      'brand': brand,
      'last4': last4,
      'expiry': _expiryController.text.trim(),
      'is_primary': false,
      'save_card': _saveCard,
    });
  }

  @override
  void dispose() {
    _numberController.dispose();
    _expiryController.dispose();
    _cvcController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              CheckoutHeader(
                title: l10n.newCardPageTitle,
                onBackTap: () => context.router.maybePop(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BankCardPreview(
                        rawNumber: _numberController.text,
                        expiry: _expiryController.text,
                      ),
                      const Gap(14),
                      CheckoutLabeledInput(
                        label: l10n.paymentCardNumberLabel,
                        controller: _numberController,
                        hintText: '0000 0000 0000 0000',
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(16),
                          const _CardNumberFormatter(),
                        ],
                        onChanged: (_) => setState(() {}),
                      ),
                      const Gap(12),
                      Row(
                        children: [
                          Expanded(
                            child: CheckoutLabeledInput(
                              label: l10n.paymentCardExpiryLabel,
                              controller: _expiryController,
                              hintText: l10n.paymentCardExpiryHint,
                              keyboardType: TextInputType.number,
                              textInputAction: TextInputAction.next,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(4),
                                const _CardExpiryFormatter(),
                              ],
                              onChanged: (_) => setState(() {}),
                            ),
                          ),
                          const Gap(12),
                          Expanded(
                            child: CheckoutLabeledInput(
                              label: l10n.paymentCardCvcLabel,
                              controller: _cvcController,
                              hintText: '•••',
                              keyboardType: TextInputType.number,
                              textInputAction: TextInputAction.done,
                              obscureText: true,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(3),
                              ],
                              onChanged: (_) => setState(() {}),
                            ),
                          ),
                        ],
                      ),
                      const Gap(18),
                      GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() => _saveCard = !_saveCard);
                        },
                        behavior: HitTestBehavior.opaque,
                        child: Row(
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 140),
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: _saveCard ? AppColors.black : AppColors.homeBg,
                                borderRadius: BorderRadius.circular(7),
                                border: Border.all(
                                  color: _saveCard
                                      ? AppColors.black
                                      : AppColors.homeSearchChipBorder,
                                  width: 1.5,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: _saveCard
                                  ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
                                  : null,
                            ),
                            const Gap(12),
                            Expanded(
                              child: Text(
                                l10n.newCardSaveForFuture,
                                style: const TextStyle(
                                  color: AppColors.homeTextPrimary,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Gap(14),
                      Row(
                        children: [
                          const Icon(
                            Icons.lock_outline_rounded,
                            size: 16,
                            color: AppColors.homeTextSecondary,
                          ),
                          const Gap(8),
                          Expanded(
                            child: Text(
                              l10n.newCardEncryptedNote,
                              style: const TextStyle(
                                color: AppColors.homeTextSecondary,
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              CheckoutStickyActionBar(
                label: l10n.paymentAddCard,
                isEnabled: _canSubmit,
                onTap: _onSubmit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CardNumberFormatter extends TextInputFormatter {
  const _CardNumberFormatter();

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(digits[i]);
    }
    final formatted = buffer.toString();
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class _CardExpiryFormatter extends TextInputFormatter {
  const _CardExpiryFormatter();

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i == 2) buffer.write('/');
      buffer.write(digits[i]);
    }
    final formatted = buffer.toString();
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
