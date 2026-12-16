import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/cart/data/cart_repository.dart';

part 'cart_cubit.freezed.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit({required this._repository}) : super(const CartState());

  final ICartRepository _repository;

  Future<void> loadCart() async {
    emit(state.copyWith(isLoading: true, failureMessage: null));

    try {
      final result = await _repository.getCart();
      if (isClosed) return;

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
          hasLoaded: true,
          currency: currency,
          items: items,
          fromFavorites: fromFavorites,
        ),
      );
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, failureMessage: errorMessageOf(error)));
    }
  }

  void incrementQuantity(String itemId) {
    final updated = state.items.map((item) {
      if ('${item['id'] ?? ''}' != itemId) return item;
      final nextQty = ((item['quantity'] as int?) ?? 1) + 1;
      return {...item, 'quantity': nextQty};
    }).toList();
    emit(state.copyWith(items: updated));
  }

  void decrementQuantity(String itemId) {
    final updated = <Map<String, dynamic>>[];
    for (final item in state.items) {
      if ('${item['id'] ?? ''}' != itemId) {
        updated.add(item);
        continue;
      }
      final currentQty = (item['quantity'] as int?) ?? 1;
      if (currentQty > 1) {
        updated.add({...item, 'quantity': currentQty - 1});
      }
    }
    emit(state.copyWith(items: updated));
  }

  void removeItem(String itemId) {
    emit(
      state.copyWith(items: state.items.where((item) => '${item['id'] ?? ''}' != itemId).toList()),
    );
  }

  void updateSize(String itemId, String newSize) {
    final updated = state.items.map((item) {
      if ('${item['id'] ?? ''}' != itemId) return item;
      return {...item, 'size': newSize};
    }).toList();
    emit(state.copyWith(items: updated));
  }

  void applyPromoCode(String code) {
    final normalized = code.trim().toUpperCase();
    if (normalized.isEmpty) {
      clearPromoCode();
      return;
    }
    emit(state.copyWith(promoCode: normalized, discountPercent: 10));
  }

  void clearPromoCode() {
    emit(state.copyWith(promoCode: null, discountPercent: 0));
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
}
