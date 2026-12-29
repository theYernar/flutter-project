import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/catalog/data/catalog_repository.dart';
import 'package:sartoria/src/feature/favorite/data/favorite_repository.dart';

part 'catalog_category_cubit.freezed.dart';

class CatalogCategoryCubit extends Cubit<CatalogCategoryState> {
  CatalogCategoryCubit({
    required this._repository,
    required this.categoryId,
    this.section = 'women',
    this._favoriteRepository,
  }) : super(const CatalogCategoryState()) {
    _favoritesSubscription = _favoriteRepository?.favoritesChanges.listen(_onFavoritesChanged);
  }

  final ICatalogRepository _repository;
  final IFavoriteRepository? _favoriteRepository;
  final String categoryId;
  final String section;
  StreamSubscription<FavoriteChangeEvent>? _favoritesSubscription;

  void _onFavoritesChanged(FavoriteChangeEvent event) {
    if (isClosed || event.isLook) return;
    final products = _currentProducts();
    if (products.isEmpty) return;
    emit(state.copyWith(favoriteIds: _resolveFavoriteIds(products)));
  }

  @override
  Future<void> close() async {
    await _favoritesSubscription?.cancel();
    return super.close();
  }

  Future<void> loadProducts({String? subFilter, Map<String, dynamic>? filters}) async {
    final targetFilter = subFilter ?? state.selectedSubFilter;
    final targetFilters = filters ?? state.activeFilters;
    emit(
      state.copyWith(
        selectedSubFilter: targetFilter,
        activeFilters: targetFilters,
        isLoading: true,
        failureMessage: null,
      ),
    );

    try {
      final results = await Future.wait<Object?>([
        _repository.getCategoryProducts(
          categoryId: categoryId,
          section: section,
          subFilter: targetFilter,
          filters: targetFilters,
        ),
        _favoriteRepository?.ensureLoaded() ?? Future<void>.value(),
      ]);
      if (isClosed) return;
      final result = results[0]! as Map<String, dynamic>;
      final products = (result['products'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();
      emit(
        state.copyWith(isLoading: false, data: result, favoriteIds: _resolveFavoriteIds(products)),
      );
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, failureMessage: errorMessageOf(error)));
    }
  }

  Future<void> applyFilters(Map<String, dynamic> filters) async {
    await loadProducts(filters: filters);
  }

  Future<void> selectSubFilter(String filterId) async {
    if (filterId == state.selectedSubFilter && state.data != null) return;
    await loadProducts(subFilter: filterId);
  }

  void setTwoColumns({required bool isTwoColumns}) {
    if (state.isTwoColumns == isTwoColumns) return;
    emit(state.copyWith(isTwoColumns: isTwoColumns));
  }

  Future<void> toggleFavorite(String productId) async {
    final wasFavorite = state.favoriteIds.contains(productId);
    final updated = Set<String>.from(state.favoriteIds);
    if (wasFavorite) {
      updated.remove(productId);
    } else {
      updated.add(productId);
    }
    emit(state.copyWith(favoriteIds: updated, actionErrorMessage: null));

    final repo = _favoriteRepository;
    if (repo == null) return;

    final product = _findProduct(productId);
    final slug = '${product?['slug'] ?? productId}'.trim();
    if (slug.isEmpty) return;

    try {
      if (wasFavorite) {
        await repo.removeFavorite(slug);
      } else {
        await repo.addFavorite(slug, itemPreview: product);
      }
    } on Object catch (error) {
      if (isClosed) return;
      final reverted = Set<String>.from(state.favoriteIds);
      if (wasFavorite) {
        reverted.add(productId);
      } else {
        reverted.remove(productId);
      }
      emit(state.copyWith(favoriteIds: reverted, actionErrorMessage: errorMessageOf(error)));
    }
  }

  void clearActionError() {
    if (state.actionErrorMessage == null) return;
    emit(state.copyWith(actionErrorMessage: null));
  }

  List<Map<String, dynamic>> _currentProducts() {
    return (state.data?['products'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
  }

  Map<String, dynamic>? _findProduct(String productId) {
    for (final product in _currentProducts()) {
      if ('${product['id'] ?? ''}' == productId || '${product['slug'] ?? ''}' == productId) {
        return product;
      }
    }
    return null;
  }

  Set<String> _resolveFavoriteIds(List<Map<String, dynamic>> products) {
    final repo = _favoriteRepository;
    if (repo == null) return state.favoriteIds;
    final ids = <String>{};
    for (final product in products) {
      final id = '${product['id'] ?? ''}';
      final slug = '${product['slug'] ?? id}';
      if (slug.isNotEmpty && repo.isFavorite(slug)) {
        ids.add(id);
      }
    }
    return ids;
  }
}

@freezed
sealed class CatalogCategoryState with _$CatalogCategoryState {
  const factory CatalogCategoryState({
    @Default('all') String selectedSubFilter,
    @Default(true) bool isTwoColumns,
    @Default(<String>{}) Set<String> favoriteIds,
    Map<String, dynamic>? activeFilters,
    Map<String, dynamic>? data,
    @Default(false) bool isLoading,
    String? failureMessage,
    String? actionErrorMessage,
  }) = _CatalogCategoryState;
}
