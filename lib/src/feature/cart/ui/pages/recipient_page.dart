import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_header.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_labeled_input.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_sticky_action_bar.dart';

@RoutePage()
class RecipientPage extends StatefulWidget {
  const RecipientPage({
    this.initialFirstName = '',
    this.initialLastName = '',
    this.initialPhone = '',
    this.initialIsSelf = true,
    this.defaultUser = const <String, dynamic>{},
    super.key,
  });

  final String initialFirstName;
  final String initialLastName;
  final String initialPhone;
  final bool initialIsSelf;
  final Map<String, dynamic> defaultUser;

  @override
  State<RecipientPage> createState() => _RecipientPageState();
}

class _RecipientPageState extends State<RecipientPage> {
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _phoneController;
  late bool _isSelf;

  @override
  void initState() {
    super.initState();
    _isSelf = widget.initialIsSelf;
    _firstNameController = TextEditingController(text: widget.initialFirstName);
    _lastNameController = TextEditingController(text: widget.initialLastName);
    _phoneController = TextEditingController(
      text: widget.initialPhone.isNotEmpty ? widget.initialPhone : '+7 ',
    );
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  bool get _canSave {
    final hasName = _firstNameController.text.trim().isNotEmpty;
    final digits = _phoneController.text.replaceAll(RegExp(r'\D'), '');
    return hasName && digits.length >= 4;
  }

  void _toggleSelf() {
    HapticFeedback.selectionClick();
    setState(() {
      _isSelf = !_isSelf;
      if (_isSelf && widget.defaultUser.isNotEmpty) {
        if (_firstNameController.text.trim().isEmpty) {
          _firstNameController.text = '${widget.defaultUser['first_name'] ?? ''}';
        }
        if (_lastNameController.text.trim().isEmpty) {
          _lastNameController.text = '${widget.defaultUser['last_name'] ?? ''}';
        }
        if (_phoneController.text.trim() == '+7' || _phoneController.text.trim().isEmpty) {
          _phoneController.text = '${widget.defaultUser['phone'] ?? '+7 '}';
        }
      }
    });
  }

  void _onSave() {
    context.router.maybePop<Map<String, dynamic>>({
      'first_name': _firstNameController.text.trim(),
      'last_name': _lastNameController.text.trim(),
      'phone': _phoneController.text.trim(),
      'is_self': _isSelf,
    });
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
                title: l10n.recipientPageTitle,
                onBackTap: () => context.router.maybePop(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CheckoutLabeledInput(
                        label: l10n.recipientFirstName,
                        controller: _firstNameController,
                        hintText: l10n.recipientFirstName,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        onChanged: (_) => setState(() {}),
                      ),
                      const Gap(12),
                      CheckoutLabeledInput(
                        label: l10n.recipientLastName,
                        controller: _lastNameController,
                        hintText: l10n.recipientLastName,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        onChanged: (_) => setState(() {}),
                      ),
                      const Gap(12),
                      CheckoutLabeledInput(
                        label: l10n.recipientPhone,
                        controller: _phoneController,
                        hintText: l10n.checkoutRecipientPhoneHint,
                        keyboardType: TextInputType.phone,
                        textInputAction: TextInputAction.done,
                        onChanged: (_) => setState(() {}),
                      ),
                      const Gap(18),
                      GestureDetector(
                        onTap: _toggleSelf,
                        behavior: HitTestBehavior.opaque,
                        child: Row(
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 140),
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: _isSelf ? AppColors.black : AppColors.homeBg,
                                borderRadius: BorderRadius.circular(7),
                                border: Border.all(
                                  color: _isSelf ? AppColors.black : AppColors.homeSearchChipBorder,
                                  width: 1.5,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: _isSelf
                                  ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
                                  : null,
                            ),
                            const Gap(12),
                            Text(
                              l10n.recipientIsSelf,
                              style: const TextStyle(
                                color: AppColors.homeTextPrimary,
                                fontSize: 15.5,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Gap(14),
                      Text(
                        l10n.recipientCourierCallHint,
                        style: const TextStyle(
                          color: AppColors.homeTextSecondary,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w400,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              CheckoutStickyActionBar(
                label: l10n.checkoutSave,
                isEnabled: _canSave,
                onTap: _onSave,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
