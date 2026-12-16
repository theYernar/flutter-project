import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/home/data/home_repository.dart';

part 'home_search_cubit.freezed.dart';

class HomeSearchCubit extends Cubit<HomeSearchState> {
  HomeSearchCubit({required this._repository}) : super(const HomeSearchState());

  final IHomeRepository _repository;

  Future<void> loadInitial({String? category}) async {
    final targetCategory = category ?? state.selectedCategory;
    emit(state.copyWith(selectedCategory: targetCategory, isLoading: true, failureMessage: null));

    try {
      final data = await _repository.getSearchData(category: targetCategory);
      if (isClosed) return;

      final categories = (data['categories'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();
      final recentQueries = (data['recent_queries'] as List<dynamic>? ?? const [])
          .map((e) => '$e')
          .toList();
      final recentlyViewed = (data['recently_viewed'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();

      emit(
        state.copyWith(
          isLoading: false,
          categories: categories,
          recentQueries: recentQueries,
          recentlyViewed: recentlyViewed,
        ),
      );

      if (state.query.trim().isNotEmpty) {
        await _runSearch(state.query, category: targetCategory);
      }
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, failureMessage: errorMessageOf(error)));
    }
  }

  Future<void> selectCategory(String categoryId) async {
    if (categoryId == state.selectedCategory) return;
    await loadInitial(category: categoryId);
  }

  Future<void> onQueryChanged(String value) async {
    emit(state.copyWith(query: value, failureMessage: null));
    if (value.trim().isEmpty) {
      emit(state.copyWith(results: const []));
      return;
    }
    await _runSearch(value, category: state.selectedCategory);
  }

  Future<void> submitQuery(String value) async {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return;

    final updatedRecent = [
      trimmed,
      ...state.recentQueries.where((q) => q.toLowerCase() != trimmed.toLowerCase()),
    ];
    emit(state.copyWith(query: trimmed, recentQueries: updatedRecent));
    await _runSearch(trimmed, category: state.selectedCategory);
  }

  void clearRecentQueries() {
    emit(state.copyWith(recentQueries: const []));
  }

  Future<void> _runSearch(String query, {required String category}) async {
    try {
      final results = await _repository.searchProducts(query: query, category: category);
      if (isClosed || state.query.trim() != query.trim()) return;
      emit(state.copyWith(results: results));
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(failureMessage: errorMessageOf(error)));
    }
  }
}

@freezed
sealed class HomeSearchState with _$HomeSearchState {
  const factory HomeSearchState({
    @Default('women') String selectedCategory,
    @Default('') String query,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> categories,
    @Default(<String>[]) List<String> recentQueries,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> recentlyViewed,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> results,
    @Default(false) bool isLoading,
    String? failureMessage,
  }) = _HomeSearchState;
}
