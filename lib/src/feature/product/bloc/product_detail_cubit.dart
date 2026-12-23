import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/product/data/product_repository.dart';

part 'product_detail_cubit.freezed.dart';

class ProductDetailCubit extends Cubit<ProductDetailState> {
  ProductDetailCubit({required this._repository}) : super(const ProductDetailState());

  final IProductRepository _repository;

  Future<void> loadProduct({
    required String productId,
    Map<String, dynamic>? initialProduct,
  }) async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true, failureMessage: null));

    try {
      final result = await _repository.getProductDetail(
        productId: productId,
        initialProduct: initialProduct,
      );
      if (isClosed) return;

      final colors = (result['colors'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();
      final sizes = (result['sizes'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();

      final defaultColorId = colors.isNotEmpty ? '${colors.first['id'] ?? ''}' : '';
      final defaultSize = sizes.firstWhere(
        (s) => s['label'] == 'S' && s['in_stock'] == true,
        orElse: () =>
            sizes.firstWhere((s) => s['in_stock'] == true, orElse: () => const <String, dynamic>{}),
      );

      emit(
        state.copyWith(
          isLoading: false,
          data: result,
          selectedColorId: defaultColorId,
          selectedSize: '${defaultSize['label'] ?? 'S'}',
        ),
      );
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, failureMessage: errorMessageOf(error)));
    }
  }

  void selectColor(String colorId) {
    if (state.selectedColorId == colorId) return;
    emit(state.copyWith(selectedColorId: colorId));
  }

  void selectSize(String size) {
    if (state.selectedSize == size) return;
    emit(state.copyWith(selectedSize: size));
  }

  void toggleFavorite() {
    emit(state.copyWith(isFavorite: !state.isFavorite));
  }

  void incrementCartCount() {
    emit(state.copyWith(cartCount: state.cartCount + 1));
  }
}

@freezed
sealed class ProductDetailState with _$ProductDetailState {
  const factory ProductDetailState({
    Map<String, dynamic>? data,
    @Default('') String selectedColorId,
    @Default('S') String selectedSize,
    @Default(false) bool isFavorite,
    @Default(2) int cartCount,
    @Default(false) bool isLoading,
    String? failureMessage,
  }) = _ProductDetailState;
}
