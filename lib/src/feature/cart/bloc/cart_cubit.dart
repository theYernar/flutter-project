import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/cart/data/cart_repository.dart';

part 'cart_cubit.freezed.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit({required this._repository}) : super(const CartState()) {
    _cartChangesSubscription = _repository.cartChanges.listen(_onCartChanged);
  }

  static const int _maxItemQuantity = 20;

  final ICartRepository _repository;
  late final StreamSubscription<Map<String, dynamic>?> _cartChangesSubscription;

  void _onCartChanged(Map<String, dynamic>? payload) {
    if (isClosed) return;
    if (payload != null) {
      _emitCartPayload(payload);
    } else {
      loadCart();
    }
  }

  @override
  Future<void> close() async {
    await _cartChangesSubscription.cancel();
    return super.close();
  }

  Future<void> loadCart() async {
    emit(state.copyWith(isLoading: true, failureMessage: null));

    try {
      final result = await _repository.getCart();
      if (isClosed) return;
      _emitCartPayload(result);
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, failureMessage: errorMessageOf(error)));
    }
  }

  Future<void> incrementQuantity(String itemId) async {
    final item = _findItem(itemId);
    if (item == null || state.isUpdating) return;

    final currentQty = (item['quantity'] as int?) ?? 1;
    final maxQty = (item['max_quantity'] as int?) ?? _maxItemQuantity;
    final effectiveMax = maxQty < _maxItemQuantity ? maxQty : _maxItemQuantity;
    if (currentQty >= effectiveMax) return;

    final variantId = _resolveVariantId(item);
    final nextQty = currentQty + 1;
    if (variantId == null) {
      final updated = state.items
          .map((e) => '${e['id'] ?? ''}' == itemId ? {...e, 'quantity': nextQty} : e)
          .toList();
      emit(state.copyWith(items: updated));
      return;
    }

    emit(state.copyWith(isUpdating: true, failureMessage: null));
    try {
      final result = await _repository.updateItemQuantity(variantId: variantId, quantity: nextQty);
      if (isClosed) return;
      _emitCartPayload(result);
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isUpdating: false, failureMessage: errorMessageOf(error)));
    }
  }

  Future<void> decrementQuantity(String itemId) async {
    final item = _findItem(itemId);
    if (item == null || state.isUpdating) return;

    final currentQty = (item['quantity'] as int?) ?? 1;
    final variantId = _resolveVariantId(item);

    if (variantId == null) {
      if (currentQty <= 1) {
        emit(
          state.copyWith(items: state.items.where((e) => '${e['id'] ?? ''}' != itemId).toList()),
        );
      } else {
        final updated = state.items
            .map((e) => '${e['id'] ?? ''}' == itemId ? {...e, 'quantity': currentQty - 1} : e)
            .toList();
        emit(state.copyWith(items: updated));
      }
      return;
    }

    emit(state.copyWith(isUpdating: true, failureMessage: null));
    try {
      final result = currentQty > 1
          ? await _repository.updateItemQuantity(variantId: variantId, quantity: currentQty - 1)
          : await _repository.removeItem(variantId: variantId);
      if (isClosed) return;
      _emitCartPayload(result);
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isUpdating: false, failureMessage: errorMessageOf(error)));
    }
  }

  Future<void> removeItem(String itemId) async {
    final item = _findItem(itemId);
    if (item == null || state.isUpdating) return;

    final variantId = _resolveVariantId(item);
    if (variantId == null) {
      emit(state.copyWith(items: state.items.where((e) => '${e['id'] ?? ''}' != itemId).toList()));
      return;
    }

    emit(state.copyWith(isUpdating: true, failureMessage: null));
    try {
      final result = await _repository.removeItem(variantId: variantId);
      if (isClosed) return;
      _emitCartPayload(result);
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isUpdating: false, failureMessage: errorMessageOf(error)));
    }
  }

  void updateSize(String itemId, String newSize) {
    final updated = state.items.map((item) {
      if ('${item['id'] ?? ''}' != itemId) return item;
      return {...item, 'size': newSize};
    }).toList();
    emit(state.copyWith(items: updated));
  }

  void clearPromoCode() {
    emit(state.copyWith(promoCode: null, discountPercent: 0));
  }

  void _emitCartPayload(Map<String, dynamic> result) {
    final items = (result['items'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
    final fromFavorites = (result['from_favorites'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    final currency = '${result['currency'] ?? '₸'}';

    emit(
      state.copyWith(
        isLoading: false,
        isUpdating: false,
        hasLoaded: true,
        failureMessage: null,
        currency: currency,
        items: items,
        fromFavorites: fromFavorites,
      ),
    );
  }

  Map<String, dynamic>? _findItem(String itemId) {
    for (final item in state.items) {
      if ('${item['id'] ?? ''}' == itemId) return item;
    }
    return null;
  }

  int? _resolveVariantId(Map<String, dynamic> item) {
    final direct = item['variant_id'];
    if (direct is int && direct > 0) return direct;
    final parsed = int.tryParse('${item['id'] ?? ''}');
    return (parsed != null && parsed > 0) ? parsed : null;
  }
}

@freezed
sealed class CartState with _$CartState {
  const factory CartState({
    @Default('₸') String currency,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> items,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> fromFavorites,
    String? promoCode,
    @Default(0) int discountPercent,
    @Default(false) bool isLoading,
    @Default(false) bool isUpdating,
    @Default(false) bool hasLoaded,
    String? failureMessage,
  }) = _CartState;

  const CartState._();

  int get totalQuantity =>
      items.fold<int>(0, (sum, item) => sum + ((item['quantity'] as int?) ?? 1));

  num get subtotal => items.fold<num>(
    0,
    (sum, item) => sum + ((item['price'] as num?) ?? 0) * ((item['quantity'] as int?) ?? 1),
  );

  num get discountAmount => discountPercent > 0 ? (subtotal * discountPercent / 100).round() : 0;

  num get total => (subtotal - discountAmount).clamp(0, double.infinity);

  bool get hasUnavailableItems => items.any((item) => item['available'] == false);
}
