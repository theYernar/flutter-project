import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/app_primary_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/cart/bloc/checkout_cubit.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_add_row.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_bottom_bar.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_delivery_toggle.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_edit_sheets.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_header.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_info_row.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_time_slots.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/payment_brand_badge.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/payment_failed_sheet.dart';

@RoutePage()
class CheckoutPage extends StatelessWidget {
  const CheckoutPage({
    required this.items,
    required this.total,
    required this.currency,
    this.promoCode,
    super.key,
  });

  final List<Map<String, dynamic>> items;
  final num total;
  final String currency;
  final String? promoCode;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CheckoutCubit(
        repository: context.repository.cartRepository,
        items: items,
        total: total,
        currency: currency,
        promoCode: promoCode,
      )..loadConfig(),
      child: const _CheckoutPageContent(),
    );
  }
}

class _CheckoutPageContent extends StatelessWidget {
  const _CheckoutPageContent();

  Future<void> _onSelectAddress(BuildContext context, CheckoutState state) async {
    final l10n = context.localized;
    final cubit = context.read<CheckoutCubit>();

    if (state.isPickup) {
      final updated = await CheckoutAddressSheet.show(
        context,
        title: l10n.checkoutPickupAddress,
        initialAddress: state.pickupAddress,
      );
      if (updated == null || !context.mounted) return;
      cubit.updatePickupAddress(updated);
      return;
    }

    if (state.savedAddresses.isNotEmpty) {
      final result = await context.router.push<Map<String, dynamic>>(
        MyAddressesRoute(
          addresses: state.savedAddresses,
          selectedAddressId: state.selectedAddressId,
          defaultCity: state.defaultCity,
          defaultStreet: state.defaultStreet,
        ),
      );
      if (result == null || !context.mounted) return;

      final selected = result['selected'];
      final addresses = (result['addresses'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();
      if (selected is Map<String, dynamic>) {
        cubit.selectAddress(
          address: selected,
          updatedSavedAddresses: addresses.isNotEmpty ? addresses : null,
        );
      }
      return;
    }

    final created = await context.router.push<Map<String, dynamic>>(
      AddressDetailsRoute(initialCity: state.defaultCity, initialStreet: state.defaultStreet),
    );
    if (created == null || !context.mounted) return;
    cubit.selectAddress(
      address: created,
      updatedSavedAddresses: [...state.savedAddresses, created],
    );
  }

  Future<void> _onEditRecipient(BuildContext context, CheckoutState state) async {
    final cubit = context.read<CheckoutCubit>();
    final result = await context.router.push<Map<String, dynamic>>(
      RecipientRoute(
        initialFirstName: state.recipientFirstName,
        initialLastName: state.recipientLastName,
        initialPhone: state.recipientPhone,
        initialIsSelf: state.recipientIsSelf,
        defaultUser: state.defaultUser,
      ),
    );
    if (result == null || !context.mounted) return;
    cubit.updateRecipient(
      firstName: '${result['first_name'] ?? ''}',
      lastName: '${result['last_name'] ?? ''}',
      phone: '${result['phone'] ?? ''}',
      isSelf: (result['is_self'] as bool?) ?? true,
    );
  }

  Future<void> _onSelectPayment(BuildContext context, CheckoutState state) async {
    final cubit = context.read<CheckoutCubit>();
    final result = await context.router.push<Map<String, dynamic>>(
      PaymentMethodsRoute(
        cards: state.savedCards,
        otherMethods: state.otherPaymentMethods,
        selectedPaymentId: state.selectedPaymentId ?? '',
      ),
    );
    if (result == null || !context.mounted) return;

    final cards = (result['cards'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    cubit.selectPayment(
      id: '${result['id'] ?? ''}',
      title: '${result['title'] ?? ''}',
      subtitle: '${result['subtitle'] ?? ''}',
      brand: result['brand'] as String?,
      updatedCards: cards.isNotEmpty ? cards : null,
    );
  }

  Future<void> _onPaymentFailed(BuildContext context, CheckoutState state) async {
    final cubit = context.read<CheckoutCubit>();
    final hasCard = state.selectedPaymentBrand != null && state.selectedPaymentBrand!.isNotEmpty;
    final action = await PaymentFailedSheet.show(
      context,
      cardLabel: hasCard ? state.selectedPaymentTitle : null,
    );
    if (!context.mounted) return;
    cubit.clearPaymentFailure();

    if (action == PaymentFailedAction.changeCard) {
      await _onSelectPayment(context, state);
    } else if (action == PaymentFailedAction.retry) {
      await cubit.submitOrder();
    }
  }

  String? _validationNotice(BuildContext context, CheckoutState state) {
    if (state.canPay) return null;
    final l10n = context.localized;

    if (!state.hasAddress && !state.hasRecipient && !state.hasPayment) {
      return l10n.checkoutMissingAll;
    }

    final missing = <String>[
      if (!state.hasAddress) l10n.checkoutMissingAddress,
      if (!state.hasRecipient) l10n.checkoutMissingRecipient,
      if (!state.hasPayment) l10n.checkoutMissingPayment,
    ];
    if (missing.isEmpty) return null;
    return l10n.checkoutMissingPrefix(missing.join(', '));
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
          child: BlocConsumer<CheckoutCubit, CheckoutState>(
            listenWhen: (prev, curr) =>
                prev.completedOrder != curr.completedOrder ||
                (!prev.paymentFailed && curr.paymentFailed),
            listener: (context, state) {
              final order = state.completedOrder;
              if (order != null) {
                context.router.replace(OrderSuccessRoute(order: order));
                return;
              }
              if (state.paymentFailed) {
                _onPaymentFailed(context, state);
              }
            },
            builder: (context, state) {
              final cubit = context.read<CheckoutCubit>();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CheckoutHeader(onBackTap: () => context.router.maybePop()),
                  if (!state.hasLoaded && state.isLoading)
                    const Expanded(
                      child: Center(child: CircularProgressIndicator(color: AppColors.brandBrown)),
                    )
                  else if (!state.hasLoaded && state.failureMessage != null)
                    Expanded(
                      child: _CheckoutFailureView(
                        message: state.failureMessage!,
                        onRetry: cubit.loadConfig,
                      ),
                    )
                  else ...[
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CheckoutDeliveryToggle(
                              selectedMethod: state.deliveryMethod,
                              onMethodSelected: cubit.selectDeliveryMethod,
                            ),
                            const Gap(8),
                            if (!state.hasAddress)
                              CheckoutAddRow(
                                icon: Icons.location_on_outlined,
                                title: l10n.checkoutAddDeliveryAddress,
                                onTap: () => _onSelectAddress(context, state),
                              )
                            else
                              CheckoutInfoRow(
                                icon: Icons.location_on_outlined,
                                title: state.isPickup
                                    ? l10n.checkoutPickupAddress
                                    : (state.selectedAddressLabel.isNotEmpty
                                          ? state.selectedAddressLabel
                                          : l10n.checkoutDeliveryAddress),
                                subtitle: state.activeAddress,
                                onTap: () => _onSelectAddress(context, state),
                              ),
                            const Gap(22),
                            CheckoutTimeSlots(
                              title: state.isPickup
                                  ? l10n.checkoutWhenToPickup
                                  : l10n.checkoutWhenToDeliver,
                              slots: state.activeSlots,
                              selectedSlotId: state.selectedSlotId,
                              isEnabled: state.hasAddress,
                              disabledHint: l10n.checkoutTimeAfterAddress,
                              onSlotSelected: cubit.selectSlot,
                            ),
                            const Gap(22),
                            Text(
                              l10n.checkoutRecipient,
                              style: const TextStyle(
                                color: AppColors.homeActionLink,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const Gap(4),
                            if (!state.hasRecipient)
                              CheckoutAddRow(
                                icon: Icons.person_outline_rounded,
                                title: l10n.checkoutAddRecipient,
                                onTap: () => _onEditRecipient(context, state),
                              )
                            else
                              CheckoutInfoRow(
                                icon: Icons.person_outline_rounded,
                                title: state.recipientFullName,
                                subtitle: state.recipientPhone,
                                onTap: () => _onEditRecipient(context, state),
                              ),
                            const Gap(22),
                            Text(
                              l10n.checkoutPayment,
                              style: const TextStyle(
                                color: AppColors.homeActionLink,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const Gap(4),
                            if (!state.hasPayment)
                              CheckoutAddRow(
                                icon: Icons.credit_card_outlined,
                                title: l10n.checkoutSelectPayment,
                                onTap: () => _onSelectPayment(context, state),
                              )
                            else if (state.selectedPaymentBrand != null &&
                                state.selectedPaymentBrand!.isNotEmpty)
                              _SelectedCardPaymentRow(
                                brand: state.selectedPaymentBrand!,
                                title: state.selectedPaymentTitle,
                                subtitle: state.selectedPaymentSubtitle,
                                onTap: () => _onSelectPayment(context, state),
                              )
                            else
                              CheckoutInfoRow(
                                icon: Icons.credit_card_outlined,
                                title: state.selectedPaymentTitle,
                                subtitle: state.selectedPaymentSubtitle,
                                onTap: () => _onSelectPayment(context, state),
                              ),
                          ],
                        ),
                      ),
                    ),
                    CheckoutBottomBar(
                      total: state.total,
                      currency: state.currency,
                      isSubmitting: state.isSubmitting,
                      isEnabled: state.canPay,
                      validationMessage: _validationNotice(context, state),
                      onPayTap: cubit.submitOrder,
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SelectedCardPaymentRow extends StatelessWidget {
  const _SelectedCardPaymentRow({
    required this.brand,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String brand;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Row(
              children: [
                PaymentBrandBadge(brand: brand),
                const Gap(14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.homeTextPrimary,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (subtitle.isNotEmpty) ...[
                        const Gap(2),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.homeTextSecondary,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const Gap(8),
                const Icon(Icons.chevron_right_rounded, color: AppColors.homeActionLink, size: 22),
              ],
            ),
          ),
        ),
        const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
      ],
    );
  }
}

class _CheckoutFailureView extends StatelessWidget {
  const _CheckoutFailureView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
            ),
            const Gap(16),
            AppPrimaryButton(label: context.localized.commonRetry, onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
