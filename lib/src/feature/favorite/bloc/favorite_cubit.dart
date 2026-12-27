import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/favorite/data/favorite_repository.dart';

part 'favorite_cubit.freezed.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit({required this._repository}) : super(const FavoriteState());

  final IFavoriteRepository _repository;

  Future<void> loadFavorites() async {
    emit(state.copyWith(isLoading: true, failureMessage: null));

    try {
      final result = await _repository.getFavorites();
      if (isClosed) return;

      final items = (result['items'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();
      final looks = (result['looks'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();

      emit(state.copyWith(isLoading: false, hasLoaded: true, items: items, looks: looks));
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, failureMessage: errorMessageOf(error)));
    }
  }

  void selectTab(String tab) {
    if (state.selectedTab == tab) return;
    emit(state.copyWith(selectedTab: tab, isSelectionMode: false, selectedIds: const {}));
  }

  void toggleSelectionMode() {
    emit(state.copyWith(isSelectionMode: !state.isSelectionMode, selectedIds: const {}));
  }

  void toggleSelectedId(String id) {
    final updated = Set<String>.from(state.selectedIds);
    if (!updated.add(id)) {
      updated.remove(id);
    }
    emit(state.copyWith(selectedIds: updated));
  }

  Future<void> removeSelected() async {
    if (state.selectedIds.isEmpty) {
      emit(state.copyWith(isSelectionMode: false));
      return;
    }

    final selected = Set<String>.from(state.selectedIds);
    final itemsToRemove = state.items.where((item) => selected.contains('${item['id'] ?? ''}'));
    final looksToRemove = state.looks.where((look) => selected.contains('${look['id'] ?? ''}'));

    final updatedItems = state.items
        .where((item) => !selected.contains('${item['id'] ?? ''}'))
        .toList();
    final updatedLooks = state.looks
        .where((look) => !selected.contains('${look['id'] ?? ''}'))
        .toList();

    emit(
      state.copyWith(
        items: updatedItems,
        looks: updatedLooks,
        isSelectionMode: false,
        selectedIds: const {},
      ),
    );

    try {
      await Future.wait<void>([
        for (final item in itemsToRemove)
          _repository.removeFavorite('${item['slug'] ?? item['id'] ?? ''}'),
        for (final look in looksToRemove)
          _repository.removeLook('${look['slug'] ?? look['id'] ?? ''}'),
      ]);
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(failureMessage: errorMessageOf(error)));
      await loadFavorites();
    }
  }

  Future<void> removeItem(String id) async {
    final target = state.items.where((item) => '${item['id'] ?? ''}' == id).firstOrNull;
    final slug = '${target?['slug'] ?? id}';

    emit(state.copyWith(items: state.items.where((item) => '${item['id'] ?? ''}' != id).toList()));

    try {
      await _repository.removeFavorite(slug);
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(failureMessage: errorMessageOf(error)));
      await loadFavorites();
    }
  }

  Future<void> removeLook(String id) async {
    final target = state.looks.where((look) => '${look['id'] ?? ''}' == id).firstOrNull;
    final slug = '${target?['slug'] ?? id}';

    emit(state.copyWith(looks: state.looks.where((look) => '${look['id'] ?? ''}' != id).toList()));

    try {
      await _repository.removeLook(slug);
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(failureMessage: errorMessageOf(error)));
      await loadFavorites();
    }
  }
}

@freezed
sealed class FavoriteState with _$FavoriteState {
  const factory FavoriteState({
    @Default('items') String selectedTab,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> items,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> looks,
    @Default(false) bool isSelectionMode,
    @Default(<String>{}) Set<String> selectedIds,
    @Default(false) bool isLoading,
    @Default(false) bool hasLoaded,
    String? failureMessage,
  }) = _FavoriteState;

  const FavoriteState._();

  bool get isEmptyAll => items.isEmpty && looks.isEmpty;

  int get priceDropCount => items.where((item) => item['price_dropped'] == true).length;
}
