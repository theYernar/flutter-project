import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/favorite/data/favorite_repository.dart';

part 'favorite_cubit.freezed.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit({required this._repository}) : super(const FavoriteState()) {
    _favoritesChangesSubscription = _repository.favoritesChanges.listen(_onFavoritesChanged);
  }

  final IFavoriteRepository _repository;
  late final StreamSubscription<FavoriteChangeEvent> _favoritesChangesSubscription;

  void _onFavoritesChanged(FavoriteChangeEvent event) {
    if (isClosed) return;

    switch (event.type) {
      case FavoriteChangeType.cleared:
        loadFavorites();
      case FavoriteChangeType.added:
        final slug = event.slug;
        if (slug != null && slug.isNotEmpty) {
          if (event.isLook) {
            final existingId = _findMatchingId(state.looks, slug);
            if (existingId != null) {
              if (state.unfavoritedLookIds.contains(existingId)) {
                final next = Set<String>.from(state.unfavoritedLookIds)..remove(existingId);
                emit(state.copyWith(unfavoritedLookIds: next));
              }
              return;
            }
          } else {
            final existingId = _findMatchingId(state.items, slug);
            if (existingId != null) {
              if (state.unfavoritedItemIds.contains(existingId)) {
                final next = Set<String>.from(state.unfavoritedItemIds)..remove(existingId);
                emit(state.copyWith(unfavoritedItemIds: next));
              }
              return;
            }
          }
        }
        loadFavorites();
      case FavoriteChangeType.removed:
        final slug = event.slug;
        if (slug == null || slug.isEmpty) return;
        if (event.isLook) {
          final existingId = _findMatchingId(state.looks, slug);
          if (existingId != null && !state.unfavoritedLookIds.contains(existingId)) {
            final next = Set<String>.from(state.unfavoritedLookIds)..add(existingId);
            emit(state.copyWith(unfavoritedLookIds: next));
          }
        } else {
          final existingId = _findMatchingId(state.items, slug);
          if (existingId != null && !state.unfavoritedItemIds.contains(existingId)) {
            final next = Set<String>.from(state.unfavoritedItemIds)..add(existingId);
            emit(state.copyWith(unfavoritedItemIds: next));
          }
        }
    }
  }

  String? _findMatchingId(List<Map<String, dynamic>> entries, String slug) {
    for (final entry in entries) {
      final entryId = '${entry['id'] ?? ''}';
      final entrySlug = '${entry['slug'] ?? ''}';
      if (entrySlug == slug || entryId == slug) return entryId;
    }
    return null;
  }

  @override
  Future<void> close() async {
    await _favoritesChangesSubscription.cancel();
    return super.close();
  }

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

      emit(
        state.copyWith(
          isLoading: false,
          hasLoaded: true,
          items: items,
          looks: looks,
          unfavoritedItemIds: const {},
          unfavoritedLookIds: const {},
        ),
      );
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
    final itemsToRemove = state.items
        .where((item) => selected.contains('${item['id'] ?? ''}'))
        .toList();
    final looksToRemove = state.looks
        .where((look) => selected.contains('${look['id'] ?? ''}'))
        .toList();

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
        unfavoritedItemIds: state.unfavoritedItemIds.difference(selected),
        unfavoritedLookIds: state.unfavoritedLookIds.difference(selected),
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

  Future<void> toggleItemFavorite(String id) async {
    final target = state.items.where((item) => '${item['id'] ?? ''}' == id).firstOrNull;
    final slug = '${target?['slug'] ?? id}';
    final wasRemoved = state.unfavoritedItemIds.contains(id);

    final nextUnfavorited = Set<String>.from(state.unfavoritedItemIds);
    if (wasRemoved) {
      nextUnfavorited.remove(id);
    } else {
      nextUnfavorited.add(id);
    }

    emit(state.copyWith(unfavoritedItemIds: nextUnfavorited, failureMessage: null));

    try {
      if (wasRemoved) {
        await _repository.addFavorite(slug, itemPreview: target);
      } else {
        await _repository.removeFavorite(slug);
      }
    } on Object catch (error) {
      if (isClosed) return;
      final reverted = Set<String>.from(state.unfavoritedItemIds);
      if (wasRemoved) {
        reverted.add(id);
      } else {
        reverted.remove(id);
      }
      emit(state.copyWith(unfavoritedItemIds: reverted, failureMessage: errorMessageOf(error)));
    }
  }

  Future<void> toggleLookFavorite(String id) async {
    final target = state.looks.where((look) => '${look['id'] ?? ''}' == id).firstOrNull;
    final slug = '${target?['slug'] ?? id}';
    final wasRemoved = state.unfavoritedLookIds.contains(id);

    final nextUnfavorited = Set<String>.from(state.unfavoritedLookIds);
    if (wasRemoved) {
      nextUnfavorited.remove(id);
    } else {
      nextUnfavorited.add(id);
    }

    emit(state.copyWith(unfavoritedLookIds: nextUnfavorited, failureMessage: null));

    try {
      if (wasRemoved) {
        await _repository.addLook(slug, lookPreview: target);
      } else {
        await _repository.removeLook(slug);
      }
    } on Object catch (error) {
      if (isClosed) return;
      final reverted = Set<String>.from(state.unfavoritedLookIds);
      if (wasRemoved) {
        reverted.add(id);
      } else {
        reverted.remove(id);
      }
      emit(state.copyWith(unfavoritedLookIds: reverted, failureMessage: errorMessageOf(error)));
    }
  }
}

@freezed
sealed class FavoriteState with _$FavoriteState {
  const factory FavoriteState({
    @Default('items') String selectedTab,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> items,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> looks,
    @Default(<String>{}) Set<String> unfavoritedItemIds,
    @Default(<String>{}) Set<String> unfavoritedLookIds,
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
