import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/catalog/data/catalog_repository.dart';

part 'catalog_category_cubit.freezed.dart';

class CatalogCategoryCubit extends Cubit<CatalogCategoryState> {
  CatalogCategoryCubit({
    required this._repository,
    required this.categoryId,
    this.section = 'women',
  }) : super(const CatalogCategoryState());

  final ICatalogRepository _repository;
  final String categoryId;
  final String section;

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
      final result = await _repository.getCategoryProducts(
        categoryId: categoryId,
        section: section,
        subFilter: targetFilter,
        filters: targetFilters,
      );
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, data: result));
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

  void toggleFavorite(String productId) {
    final updated = Set<String>.from(state.favoriteIds);
    if (!updated.add(productId)) {
      updated.remove(productId);
    }
    emit(state.copyWith(favoriteIds: updated));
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
  }) = _CatalogCategoryState;
}
