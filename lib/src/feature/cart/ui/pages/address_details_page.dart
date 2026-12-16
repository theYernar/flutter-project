import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/address_label_selector.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_edit_sheets.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_header.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_info_row.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_labeled_input.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_sticky_action_bar.dart';

@RoutePage()
class AddressDetailsPage extends StatefulWidget {
  const AddressDetailsPage({
    this.initialCity = 'Алматы',
    this.initialStreet = 'пр. Достык, 97',
    super.key,
  });

  final String initialCity;
  final String initialStreet;

  @override
  State<AddressDetailsPage> createState() => _AddressDetailsPageState();
}

class _AddressDetailsPageState extends State<AddressDetailsPage> {
  late String _city;
  late String _street;
  late final TextEditingController _apartmentController;
  late final TextEditingController _entranceController;
  late final TextEditingController _floorController;
  late final TextEditingController _intercomController;
  late final TextEditingController _commentController;
  String _labelType = 'home';

  @override
  void initState() {
    super.initState();
    _city = widget.initialCity;
    _street = widget.initialStreet;
    _apartmentController = TextEditingController();
    _entranceController = TextEditingController();
    _floorController = TextEditingController();
    _intercomController = TextEditingController();
    _commentController = TextEditingController();
  }

  @override
  void dispose() {
    _apartmentController.dispose();
    _entranceController.dispose();
    _floorController.dispose();
    _intercomController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _onEditStreet() async {
    final l10n = context.localized;
    final updated = await CheckoutAddressSheet.show(
      context,
      title: l10n.addressStreetLabel,
      initialAddress: _street,
    );
    if (updated == null || updated.isEmpty || !mounted) return;
    setState(() => _street = updated);
  }

  void _onSave() {
    final l10n = context.localized;
    final apartment = _apartmentController.text.trim();
    final label = switch (_labelType) {
      'home' => l10n.addressLabelHome,
      'work' => l10n.addressLabelWork,
      _ => l10n.addressLabelOther,
    };

    final parts = <String>[
      if (_city.isNotEmpty) _city,
      if (_street.isNotEmpty) _street,
      if (apartment.isNotEmpty) 'кв. $apartment',
    ];

    context.router.maybePop<Map<String, dynamic>>({
      'id': 'addr_${DateTime.now().millisecondsSinceEpoch}',
      'label_type': _labelType,
      'label': label,
      'city': _city,
      'street': _street,
      'apartment': apartment,
      'entrance': _entranceController.text.trim(),
      'floor': _floorController.text.trim(),
      'intercom': _intercomController.text.trim(),
      'comment': _commentController.text.trim(),
      'formatted': parts.join(', '),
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
                title: l10n.addressPageTitle,
                onBackTap: () => context.router.maybePop(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CheckoutInfoRow(
                        icon: Icons.location_on_outlined,
                        title: _street.isNotEmpty ? _street : l10n.addressStreetLabel,
                        subtitle: l10n.addressChangeOnMap(_city),
                        onTap: _onEditStreet,
                      ),
                      const Gap(14),
                      Row(
                        children: [
                          Expanded(
                            child: CheckoutLabeledInput(
                              label: l10n.addressApartment,
                              controller: _apartmentController,
                              hintText: '—',
                              keyboardType: TextInputType.text,
                              textInputAction: TextInputAction.next,
                            ),
                          ),
                          const Gap(10),
                          Expanded(
                            child: CheckoutLabeledInput(
                              label: l10n.addressEntrance,
                              controller: _entranceController,
                              hintText: '—',
                              keyboardType: TextInputType.number,
                              textInputAction: TextInputAction.next,
                            ),
                          ),
                          const Gap(10),
                          Expanded(
                            child: CheckoutLabeledInput(
                              label: l10n.addressFloor,
                              controller: _floorController,
                              hintText: '—',
                              keyboardType: TextInputType.number,
                              textInputAction: TextInputAction.next,
                            ),
                          ),
                        ],
                      ),
                      const Gap(12),
                      CheckoutLabeledInput(
                        label: l10n.addressIntercom,
                        controller: _intercomController,
                        hintText: l10n.addressIntercomHint,
                        textInputAction: TextInputAction.next,
                      ),
                      const Gap(12),
                      CheckoutLabeledInput(
                        label: l10n.addressCourierComment,
                        controller: _commentController,
                        hintText: l10n.addressCourierCommentHint,
                        textInputAction: TextInputAction.done,
                      ),
                      const Gap(22),
                      AddressLabelSelector(
                        selectedType: _labelType,
                        onTypeSelected: (type) => setState(() => _labelType = type),
                      ),
                    ],
                  ),
                ),
              ),
              CheckoutStickyActionBar(
                label: l10n.addressSaveButton,
                isEnabled: _street.trim().isNotEmpty,
                onTap: _onSave,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
