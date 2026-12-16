import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_add_row.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_header.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_sticky_action_bar.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/payment_card_tile.dart';

@RoutePage()
class PaymentMethodsPage extends StatefulWidget {
  const PaymentMethodsPage({
    required this.cards,
    required this.otherMethods,
    this.selectedPaymentId = '',
    super.key,
  });

  final List<Map<String, dynamic>> cards;
  final List<Map<String, dynamic>> otherMethods;
  final String selectedPaymentId;

  @override
  State<PaymentMethodsPage> createState() => _PaymentMethodsPageState();
}

class _PaymentMethodsPageState extends State<PaymentMethodsPage> {
  late List<Map<String, dynamic>> _cards;
  late String _selectedId;

  @override
  void initState() {
    super.initState();
    _cards = widget.cards.map((item) => Map<String, dynamic>.from(item)).toList();
    if (widget.selectedPaymentId.isNotEmpty) {
      _selectedId = widget.selectedPaymentId;
    } else if (_cards.isNotEmpty) {
      _selectedId = '${_cards.first['id'] ?? ''}';
    } else if (widget.otherMethods.isNotEmpty) {
      _selectedId = '${widget.otherMethods.first['id'] ?? ''}';
    } else {
      _selectedId = '';
    }
  }

  Future<void> _onAddCard() async {
    final added = await context.router.push<Map<String, dynamic>>(const AddCardRoute());
    if (added == null || !mounted) return;
    setState(() {
      _cards = [..._cards, added];
      _selectedId = '${added['id'] ?? ''}';
    });
  }

  String _cardSubtitle(BuildContext context, Map<String, dynamic> card) {
    final l10n = context.localized;
    final expiry = '${card['expiry'] ?? ''}';
    final isPrimary = card['is_primary'] == true;
    return isPrimary ? l10n.paymentCardPrimaryExpiry(expiry) : l10n.paymentCardExpiry(expiry);
  }

  void _onConfirm() {
    final l10n = context.localized;

    for (final card in _cards) {
      if ('${card['id'] ?? ''}' == _selectedId) {
        final last4 = '${card['last4'] ?? ''}';
        final isPrimary = card['is_primary'] == true;
        final expiry = '${card['expiry'] ?? ''}';
        context.router.maybePop<Map<String, dynamic>>({
          'id': _selectedId,
          'title': '···· $last4',
          'subtitle': isPrimary ? l10n.paymentPrimaryCard : l10n.paymentCardExpiry(expiry),
          'brand': '${card['brand'] ?? ''}',
          'cards': _cards,
        });
        return;
      }
    }

    for (final method in widget.otherMethods) {
      if ('${method['id'] ?? ''}' == _selectedId) {
        context.router.maybePop<Map<String, dynamic>>({
          'id': _selectedId,
          'title': '${method['title'] ?? ''}',
          'subtitle': '${method['subtitle'] ?? ''}',
          'brand': null,
          'cards': _cards,
        });
        return;
      }
    }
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
                title: l10n.paymentPageTitle,
                onBackTap: () => context.router.maybePop(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.paymentMyCards,
                        style: const TextStyle(
                          color: AppColors.homeActionLink,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const Gap(12),
                      for (var i = 0; i < _cards.length; i++) ...[
                        if (i > 0) const Gap(12),
                        PaymentCardTile(
                          title: '···· ${_cards[i]['last4'] ?? ''}',
                          subtitle: _cardSubtitle(context, _cards[i]),
                          brand: '${_cards[i]['brand'] ?? ''}',
                          isSelected: '${_cards[i]['id'] ?? ''}' == _selectedId,
                          onTap: () => setState(() => _selectedId = '${_cards[i]['id'] ?? ''}'),
                        ),
                      ],
                      const Gap(8),
                      CheckoutAddRow(
                        icon: Icons.credit_card_outlined,
                        title: l10n.paymentAddCard,
                        onTap: _onAddCard,
                      ),
                      if (widget.otherMethods.isNotEmpty) ...[
                        const Gap(20),
                        Text(
                          l10n.paymentOtherMethods,
                          style: const TextStyle(
                            color: AppColors.homeActionLink,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const Gap(12),
                        for (var i = 0; i < widget.otherMethods.length; i++) ...[
                          if (i > 0) const Gap(12),
                          PaymentCardTile(
                            title: '${widget.otherMethods[i]['title'] ?? ''}',
                            subtitle: '${widget.otherMethods[i]['subtitle'] ?? ''}',
                            isSelected: '${widget.otherMethods[i]['id'] ?? ''}' == _selectedId,
                            onTap: () => setState(
                              () => _selectedId = '${widget.otherMethods[i]['id'] ?? ''}',
                            ),
                          ),
                        ],
                      ],
                      const Gap(18),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 1),
                            child: Icon(
                              Icons.lock_outline_rounded,
                              size: 16,
                              color: AppColors.homeTextSecondary,
                            ),
                          ),
                          const Gap(8),
                          Expanded(
                            child: Text(
                              l10n.paymentSecurityNote,
                              style: const TextStyle(
                                color: AppColors.homeTextSecondary,
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                height: 1.35,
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
                label: l10n.paymentDone,
                isEnabled: _selectedId.isNotEmpty,
                onTap: _onConfirm,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
