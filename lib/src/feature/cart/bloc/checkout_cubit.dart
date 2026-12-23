import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/cart/data/cart_repository.dart';

part 'checkout_cubit.freezed.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit({
    required this._repository,
    required List<Map<String, dynamic>> items,
    required num total,
    required String currency,
    String? promoCode,
  }) : super(CheckoutState(items: items, total: total, currency: currency, promoCode: promoCode));

  final ICartRepository _repository;
  late final String _idempotencyKey = _generateUuidV4();

  static String _generateUuidV4() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;

    String hex(int start, int end) =>
        bytes.sublist(start, end).map((b) => b.toRadixString(16).padLeft(2, '0')).join();

    return '${hex(0, 4)}-${hex(4, 6)}-${hex(6, 8)}-${hex(8, 10)}-${hex(10, 16)}';
  }

  Future<void> loadConfig() async {
    emit(state.copyWith(isLoading: true, failureMessage: null));

    try {
      final config = await _repository.getCheckoutConfig();
      if (isClosed) return;

      final savedAddresses = (config['saved_addresses'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
      final deliverySlots = (config['delivery_slots'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();
      final pickupSlots = (config['pickup_slots'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();
      final savedCards = (config['saved_cards'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
      final otherPaymentMethods = (config['other_payment_methods'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
      final paymentMethods = (config['payment_methods'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();
      final defaultUser = config['default_user'] is Map<String, dynamic>
          ? Map<String, dynamic>.from(config['default_user'] as Map<String, dynamic>)
          : const <String, dynamic>{};

      emit(
        state.copyWith(
          isLoading: false,
          hasLoaded: true,
          defaultCity: '${config['default_city'] ?? 'Алматы'}',
          defaultStreet: '${config['default_street'] ?? ''}',
          pickupAddress: '${config['pickup_address'] ?? ''}',
          savedAddresses: savedAddresses,
          deliverySlots: deliverySlots,
          pickupSlots: pickupSlots,
          defaultUser: defaultUser,
          savedCards: savedCards,
          otherPaymentMethods: otherPaymentMethods,
          paymentMethods: paymentMethods,
        ),
      );
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, failureMessage: errorMessageOf(error)));
    }
  }

  void selectDeliveryMethod(String method) {
    if (state.deliveryMethod == method) return;
    final slots = method == 'pickup' ? state.pickupSlots : state.deliverySlots;
    final hasAddr = method == 'pickup'
        ? state.pickupAddress.isNotEmpty
        : state.deliveryAddress.isNotEmpty;
    final nextSlotId = hasAddr && slots.isNotEmpty ? '${slots.first['id'] ?? ''}' : '';
    emit(state.copyWith(deliveryMethod: method, selectedSlotId: nextSlotId));
  }

  void selectSlot(String slotId) {
    if (!state.hasAddress) return;
    emit(state.copyWith(selectedSlotId: slotId));
  }

  void selectAddress({
    required Map<String, dynamic> address,
    List<Map<String, dynamic>>? updatedSavedAddresses,
  }) {
    final formatted = '${address['formatted'] ?? ''}'.trim();
    if (formatted.isEmpty) return;

    final nextSlotId = state.selectedSlotId.isNotEmpty
        ? state.selectedSlotId
        : (state.deliverySlots.isNotEmpty ? '${state.deliverySlots.first['id'] ?? ''}' : '');

    emit(
      state.copyWith(
        savedAddresses: updatedSavedAddresses ?? state.savedAddresses,
        selectedAddressId: '${address['id'] ?? ''}',
        selectedAddressLabel: '${address['label'] ?? ''}',
        deliveryAddress: formatted,
        selectedSlotId: nextSlotId,
      ),
    );
  }

  void updatePickupAddress(String address) {
    final trimmed = address.trim();
    if (trimmed.isEmpty) return;
    final nextSlotId = state.selectedSlotId.isNotEmpty
        ? state.selectedSlotId
        : (state.pickupSlots.isNotEmpty ? '${state.pickupSlots.first['id'] ?? ''}' : '');
    emit(state.copyWith(pickupAddress: trimmed, selectedSlotId: nextSlotId));
  }

  void updateRecipient({
    required String firstName,
    required String lastName,
    required String phone,
    required bool isSelf,
  }) {
    emit(
      state.copyWith(
        recipientFirstName: firstName.trim(),
        recipientLastName: lastName.trim(),
        recipientPhone: phone.trim(),
        recipientIsSelf: isSelf,
      ),
    );
  }

  void selectPayment({
    required String id,
    required String title,
    required String subtitle,
    String? brand,
    List<Map<String, dynamic>>? updatedCards,
  }) {
    emit(
      state.copyWith(
        savedCards: updatedCards ?? state.savedCards,
        selectedPaymentId: id,
        selectedPaymentTitle: title,
        selectedPaymentSubtitle: subtitle,
        selectedPaymentBrand: brand,
      ),
    );
  }

  Future<void> submitOrder() async {
    if (state.isSubmitting || !state.canPay) return;
    emit(state.copyWith(isSubmitting: true, failureMessage: null, paymentFailed: false));

    try {
      final order = await _repository.submitOrder({
        'idempotency_key': _idempotencyKey,
        'delivery_method': state.deliveryMethod,
        'delivery_slot_id': state.selectedSlotId,
        'delivery_slot_label': state.selectedSlotLabel,
        'address': state.activeAddress,
        'recipient_name': state.recipientFullName,
        'recipient_phone': state.recipientPhone,
        'payment_method': state.selectedPaymentId,
        'payment_brand': state.selectedPaymentBrand,
        'promo_code': state.promoCode,
        'total_quantity': state.totalQuantity,
        'total': state.total,
        'currency': state.currency,
        'items': state.items,
      });
      if (isClosed) return;

      emit(state.copyWith(isSubmitting: false, completedOrder: order));
    } on Object catch (error) {
      if (isClosed) return;
      emit(
        state.copyWith(
          isSubmitting: false,
          paymentFailed: true,
          failureMessage: errorMessageOf(error),
        ),
      );
    }
  }

  void clearPaymentFailure() {
    if (!state.paymentFailed) return;
    emit(state.copyWith(paymentFailed: false, failureMessage: null));
  }
}

@freezed
sealed class CheckoutState with _$CheckoutState {
  const factory CheckoutState({
    required List<Map<String, dynamic>> items,
    required num total,
    required String currency,
    String? promoCode,
    @Default('courier') String deliveryMethod,
    @Default('Алматы') String defaultCity,
    @Default('') String defaultStreet,
    @Default('') String deliveryAddress,
    @Default('') String selectedAddressId,
    @Default('') String selectedAddressLabel,
    @Default('') String pickupAddress,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> savedAddresses,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> deliverySlots,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> pickupSlots,
    @Default('') String selectedSlotId,
    @Default('') String recipientFirstName,
    @Default('') String recipientLastName,
    @Default('') String recipientPhone,
    @Default(true) bool recipientIsSelf,
    @Default(<String, dynamic>{}) Map<String, dynamic> defaultUser,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> savedCards,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> otherPaymentMethods,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> paymentMethods,
    String? selectedPaymentId,
    @Default('') String selectedPaymentTitle,
    @Default('') String selectedPaymentSubtitle,
    String? selectedPaymentBrand,
    @Default(false) bool isLoading,
    @Default(false) bool hasLoaded,
    @Default(false) bool isSubmitting,
    @Default(false) bool paymentFailed,
    String? failureMessage,
    Map<String, dynamic>? completedOrder,
  }) = _CheckoutState;

  const CheckoutState._();

  bool get isPickup => deliveryMethod == 'pickup';

  String get activeAddress => isPickup ? pickupAddress : deliveryAddress;

  bool get hasAddress => activeAddress.isNotEmpty;

  String get recipientFullName => '$recipientFirstName $recipientLastName'.trim();

  bool get hasRecipient => recipientFullName.isNotEmpty && recipientPhone.isNotEmpty;

  bool get hasPayment => selectedPaymentId != null && selectedPaymentId!.isNotEmpty;

  bool get canPay => hasAddress && selectedSlotId.isNotEmpty && hasRecipient && hasPayment;

  List<Map<String, dynamic>> get activeSlots => isPickup ? pickupSlots : deliverySlots;

  String get selectedSlotLabel {
    for (final slot in activeSlots) {
      if ('${slot['id'] ?? ''}' == selectedSlotId) {
        return '${slot['label'] ?? ''}';
      }
    }
    return activeSlots.isNotEmpty ? '${activeSlots.first['label'] ?? ''}' : '';
  }

  int get totalQuantity =>
      items.fold<int>(0, (sum, item) => sum + ((item['quantity'] as int?) ?? 1));
}
