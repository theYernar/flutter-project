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

  void removeSelected() {
    if (state.selectedIds.isEmpty) {
      emit(state.copyWith(isSelectionMode: false));
      return;
    }

    final updatedItems = state.items
        .where((item) => !state.selectedIds.contains('${item['id'] ?? ''}'))
        .toList();
    final updatedLooks = state.looks
        .where((look) => !state.selectedIds.contains('${look['id'] ?? ''}'))
        .toList();

    emit(
      state.copyWith(
        items: updatedItems,
        looks: updatedLooks,
        isSelectionMode: false,
        selectedIds: const {},
      ),
    );
  }

  void removeItem(String id) {
    emit(state.copyWith(items: state.items.where((item) => '${item['id'] ?? ''}' != id).toList()));
  }

  void removeLook(String id) {
    emit(state.copyWith(looks: state.looks.where((look) => '${look['id'] ?? ''}' != id).toList()));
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
