import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_add_row.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_header.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_sticky_action_bar.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/saved_address_card.dart';

@RoutePage()
class MyAddressesPage extends StatefulWidget {
  const MyAddressesPage({
    required this.addresses,
    this.selectedAddressId = '',
    this.defaultCity = 'Алматы',
    this.defaultStreet = 'пр. Достык, 97',
    super.key,
  });

  final List<Map<String, dynamic>> addresses;
  final String selectedAddressId;
  final String defaultCity;
  final String defaultStreet;

  @override
  State<MyAddressesPage> createState() => _MyAddressesPageState();
}

class _MyAddressesPageState extends State<MyAddressesPage> {
  late List<Map<String, dynamic>> _addresses;
  late String _selectedId;

  @override
  void initState() {
    super.initState();
    _addresses = widget.addresses.map((item) => Map<String, dynamic>.from(item)).toList();
    _selectedId = widget.selectedAddressId.isNotEmpty
        ? widget.selectedAddressId
        : (_addresses.isNotEmpty ? '${_addresses.first['id'] ?? ''}' : '');
  }

  Future<void> _onAddNewAddress() async {
    final result = await context.router.push<Map<String, dynamic>>(
      AddressDetailsRoute(initialCity: widget.defaultCity, initialStreet: widget.defaultStreet),
    );
    if (result == null || !mounted) return;
    setState(() {
      _addresses = [..._addresses, result];
      _selectedId = '${result['id'] ?? ''}';
    });
  }

  void _onConfirm() {
    if (_addresses.isEmpty) return;
    final selected = _addresses.firstWhere(
      (item) => '${item['id'] ?? ''}' == _selectedId,
      orElse: () => _addresses.first,
    );
    context.router.maybePop<Map<String, dynamic>>({'selected': selected, 'addresses': _addresses});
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
                title: l10n.myAddressesTitle,
                onBackTap: () => context.router.maybePop(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                  child: Column(
                    children: [
                      for (var i = 0; i < _addresses.length; i++) ...[
                        if (i > 0) const Gap(12),
                        SavedAddressCard(
                          address: _addresses[i],
                          isSelected: '${_addresses[i]['id'] ?? ''}' == _selectedId,
                          onTap: () => setState(() => _selectedId = '${_addresses[i]['id'] ?? ''}'),
                        ),
                      ],
                      const Gap(8),
                      CheckoutAddRow(
                        icon: Icons.add_rounded,
                        title: l10n.myAddressesNewTitle,
                        subtitle: l10n.myAddressesNewSubtitle,
                        onTap: _onAddNewAddress,
                      ),
                    ],
                  ),
                ),
              ),
              CheckoutStickyActionBar(
                label: l10n.myAddressesDeliverHere,
                isEnabled: _selectedId.isNotEmpty && _addresses.isNotEmpty,
                onTap: _onConfirm,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
