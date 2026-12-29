import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/cart/data/cart_repository.dart';
import 'package:sartoria/src/feature/favorite/data/favorite_repository.dart';
import 'package:sartoria/src/feature/product/data/product_repository.dart';

part 'product_detail_cubit.freezed.dart';

class ProductDetailCubit extends Cubit<ProductDetailState> {
  ProductDetailCubit({required this._repository, this._cartRepository, this._favoriteRepository})
    : super(const ProductDetailState());

  final IProductRepository _repository;
  final ICartRepository? _cartRepository;
  final IFavoriteRepository? _favoriteRepository;

  Future<void> loadProduct({
    required String productId,
    Map<String, dynamic>? initialProduct,
  }) async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true, failureMessage: null));

    try {
      final results = await Future.wait<Object?>([
        _repository.getProductDetail(productId: productId, initialProduct: initialProduct),
        _favoriteRepository?.ensureLoaded() ?? Future<void>.value(),
      ]);
      if (isClosed) return;
      final result = results[0]! as Map<String, dynamic>;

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
      final slug = '${result['slug'] ?? productId}';
      final isFavorite = _favoriteRepository?.isFavorite(slug) ?? false;

      emit(
        state.copyWith(
          isLoading: false,
          data: result,
          selectedColorId: defaultColorId,
          selectedSize: '${defaultSize['label'] ?? 'S'}',
          isFavorite: isFavorite,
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

  Future<void> toggleFavorite() async {
    final data = state.data;
    final slug = '${data?['slug'] ?? data?['id'] ?? ''}'.trim();
    final nextFavorite = !state.isFavorite;
    emit(state.copyWith(isFavorite: nextFavorite, actionErrorMessage: null));

    final repo = _favoriteRepository;
    if (repo == null || slug.isEmpty) return;

    try {
      if (nextFavorite) {
        final images = (data?['images'] as List<dynamic>? ?? const []).map((e) => '$e').toList();
        final originalPrice = data?['original_price'];
        final price = data?['price'];
        await repo.addFavorite(
          slug,
          itemPreview: {
            'id': slug,
            'slug': slug,
            'title': '${data?['title'] ?? ''}',
            'price': originalPrice ?? price ?? 0,
            'sale_price': originalPrice != null ? price : null,
            'currency': '${data?['currency'] ?? '₸'}',
            'image_url': images.isNotEmpty ? images.first : '',
          },
        );
      } else {
        await repo.removeFavorite(slug);
      }
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isFavorite: !nextFavorite, actionErrorMessage: errorMessageOf(error)));
    }
  }

  Future<bool> addToCart() async {
    final data = state.data;
    if (data == null || state.isAddingToCart) return false;

    final cartRepo = _cartRepository;
    final variantId = _resolveSelectedVariantId(data);
    if (cartRepo == null || variantId == null) {
      emit(state.copyWith(cartCount: state.cartCount + 1));
      return true;
    }

    emit(state.copyWith(isAddingToCart: true, actionErrorMessage: null));
    try {
      final colors = (data['colors'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();
      final activeColor = colors.firstWhere(
        (c) => c['id'] == state.selectedColorId,
        orElse: () => colors.isNotEmpty ? colors.first : const <String, dynamic>{},
      );
      final images = (data['images'] as List<dynamic>? ?? const []).map((e) => '$e').toList();

      final cart = await cartRepo.addItem(
        variantId: variantId,
        itemPreview: {
          'slug': '${data['slug'] ?? ''}',
          'title': '${data['title'] ?? ''}',
          'color_name': '${activeColor['name'] ?? ''}',
          'size': state.selectedSize,
          'price': data['price'] as num? ?? 0,
          'original_price': data['original_price'],
          'currency': '${data['currency'] ?? '₸'}',
          'image_url': images.isNotEmpty ? images.first : '',
          'sizes': data['sizes'],
        },
      );
      if (isClosed) return false;

      final count = (cart['count'] as int?) ?? (state.cartCount + 1);
      emit(state.copyWith(isAddingToCart: false, cartCount: count));
      return true;
    } on Object catch (error) {
      if (isClosed) return false;
      emit(state.copyWith(isAddingToCart: false, actionErrorMessage: errorMessageOf(error)));
      return false;
    }
  }

  void incrementCartCount() {
    emit(state.copyWith(cartCount: state.cartCount + 1));
  }

  void clearActionError() {
    if (state.actionErrorMessage == null) return;
    emit(state.copyWith(actionErrorMessage: null));
  }

  int? _resolveSelectedVariantId(Map<String, dynamic> data) {
    final variants = (data['variants'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    final selectedSize = state.selectedSize.trim().toLowerCase();
    final selectedColor = state.selectedColorId.trim().toLowerCase();

    for (final v in variants) {
      final sizeMatch = '${v['size'] ?? ''}'.trim().toLowerCase() == selectedSize;
      final colorMatch =
          selectedColor.isEmpty || '${v['color'] ?? ''}'.trim().toLowerCase() == selectedColor;
      final id = v['id'] as int?;
      if (sizeMatch && colorMatch && v['available'] == true && id != null && id > 0) {
        return id;
      }
    }

    for (final v in variants) {
      final sizeMatch = '${v['size'] ?? ''}'.trim().toLowerCase() == selectedSize;
      final id = v['id'] as int?;
      if (sizeMatch && id != null && id > 0) return id;
    }

    final sizes = (data['sizes'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    for (final s in sizes) {
      if ('${s['label'] ?? ''}'.trim().toLowerCase() == selectedSize) {
        final id = s['variant_id'] as int?;
        if (id != null && id > 0) return id;
      }
    }

    for (final v in variants) {
      final id = v['id'] as int?;
      if (id != null && id > 0) return id;
    }
    return null;
  }
}

@freezed
sealed class ProductDetailState with _$ProductDetailState {
  const factory ProductDetailState({
    Map<String, dynamic>? data,
    @Default('') String selectedColorId,
    @Default('S') String selectedSize,
    @Default(false) bool isFavorite,
    @Default(0) int cartCount,
    @Default(false) bool isLoading,
    @Default(false) bool isAddingToCart,
    String? failureMessage,
    String? actionErrorMessage,
  }) = _ProductDetailState;
}
