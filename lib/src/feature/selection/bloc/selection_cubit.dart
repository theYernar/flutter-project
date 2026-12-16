import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/selection/data/selection_repository.dart';

part 'selection_cubit.freezed.dart';

enum SelectionTryOnOverlay { none, creatingLook, tryingGarment }

class SelectionCubit extends Cubit<SelectionState> {
  SelectionCubit({required this._repository}) : super(const SelectionState());

  final ISelectionRepository _repository;
  Timer? _toastTimer;

  Future<void> loadSelection() async {
    emit(state.copyWith(isLoading: true, failureMessage: null));

    try {
      final result = await _repository.getSelectionData();
      if (isClosed) return;

      final garments = (result['garments'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
      final recommendedSize = '${result['recommended_size'] ?? 'S'}';
      final initialGarment = garments.isNotEmpty ? garments.first : null;
      final initialId = initialGarment != null ? '${initialGarment['id'] ?? ''}' : '';
      final initialSize = _resolveInitialSize(initialGarment, recommendedSize);

      emit(
        state.copyWith(
          isLoading: false,
          hasLoaded: true,
          onboardingImageUrl: '${result['onboarding_image_url'] ?? ''}',
          recommendedSize: recommendedSize,
          garments: garments,
          selectedGarmentId: initialId,
          selectedSize: initialSize,
        ),
      );
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, failureMessage: errorMessageOf(error)));
    }
  }

  Future<void> createMyLook() async {
    if (state.garments.isEmpty) return;
    final targetId = state.selectedGarmentId.isNotEmpty
        ? state.selectedGarmentId
        : '${state.garments.first['id'] ?? ''}';

    emit(
      state.copyWith(
        hasLook: true,
        isAiMode: true,
        selectedGarmentId: targetId,
        overlay: SelectionTryOnOverlay.creatingLook,
      ),
    );

    try {
      await _repository.generateTryOn(garmentId: targetId, useUserPhoto: true);
      if (isClosed) return;
      emit(state.copyWith(overlay: SelectionTryOnOverlay.none));
    } on Object catch (error) {
      if (isClosed) return;
      emit(
        state.copyWith(overlay: SelectionTryOnOverlay.none, failureMessage: errorMessageOf(error)),
      );
    }
  }

  void tryOnModel() {
    if (state.garments.isEmpty) return;
    final targetId = state.selectedGarmentId.isNotEmpty
        ? state.selectedGarmentId
        : '${state.garments.first['id'] ?? ''}';
    emit(
      state.copyWith(
        hasLook: true,
        isAiMode: false,
        selectedGarmentId: targetId,
        overlay: SelectionTryOnOverlay.none,
      ),
    );
  }

  void resetToOnboarding() {
    emit(state.copyWith(hasLook: false, overlay: SelectionTryOnOverlay.none));
  }

  Future<void> selectGarment(String garmentId) async {
    if (garmentId == state.selectedGarmentId || state.overlay != SelectionTryOnOverlay.none) {
      return;
    }

    final garment = state.garments.firstWhere(
      (item) => '${item['id'] ?? ''}' == garmentId,
      orElse: () => const <String, dynamic>{},
    );
    if (garment.isEmpty) return;

    final nextSize = _resolveInitialSize(garment, state.recommendedSize);

    emit(
      state.copyWith(
        selectedGarmentId: garmentId,
        selectedSize: nextSize,
        overlay: SelectionTryOnOverlay.tryingGarment,
      ),
    );

    try {
      await _repository.generateTryOn(garmentId: garmentId, useUserPhoto: state.isAiMode);
      if (isClosed) return;
      emit(state.copyWith(overlay: SelectionTryOnOverlay.none));
    } on Object catch (error) {
      if (isClosed) return;
      emit(
        state.copyWith(overlay: SelectionTryOnOverlay.none, failureMessage: errorMessageOf(error)),
      );
    }
  }

  void selectSize(String size) {
    emit(state.copyWith(selectedSize: size));
  }

  void toggleSaveLook() {
    final id = state.selectedGarmentId;
    if (id.isEmpty) return;
    final next = Set<String>.from(state.savedGarmentIds);
    if (next.contains(id)) {
      next.remove(id);
    } else {
      next.add(id);
    }
    emit(state.copyWith(savedGarmentIds: next));
  }

  void addCurrentToCart() {
    final garment = state.selectedGarment;
    if (garment == null) return;

    final key = state.currentCartKey;
    final nextCartKeys = Set<String>.from(state.addedCartKeys)..add(key);

    emit(
      state.copyWith(
        addedCartKeys: nextCartKeys,
        toastTitle: '${garment['title'] ?? ''}',
        toastSize: state.selectedSize,
      ),
    );

    _toastTimer?.cancel();
    _toastTimer = Timer(const Duration(seconds: 3), () {
      if (isClosed) return;
      emit(state.copyWith(toastTitle: null, toastSize: null));
    });
  }

  String _resolveInitialSize(Map<String, dynamic>? garment, String recommended) {
    if (garment == null) return recommended;
    final sizes = (garment['sizes'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    final hasRecommended = sizes.any(
      (s) => '${s['label'] ?? ''}' == recommended && s['in_stock'] != false,
    );
    if (hasRecommended) return recommended;
    for (final s in sizes) {
      if (s['in_stock'] != false) return '${s['label'] ?? recommended}';
    }
    return recommended;
  }

  @override
  Future<void> close() {
    _toastTimer?.cancel();
    return super.close();
  }
}

@freezed
sealed class SelectionState with _$SelectionState {
  const factory SelectionState({
    @Default('') String onboardingImageUrl,
    @Default('S') String recommendedSize,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> garments,
    @Default(false) bool hasLook,
    @Default(true) bool isAiMode,
    @Default('') String selectedGarmentId,
    @Default('S') String selectedSize,
    @Default(SelectionTryOnOverlay.none) SelectionTryOnOverlay overlay,
    @Default(<String>{}) Set<String> savedGarmentIds,
    @Default(<String>{}) Set<String> addedCartKeys,
    String? toastTitle,
    String? toastSize,
    @Default(false) bool isLoading,
    @Default(false) bool hasLoaded,
    String? failureMessage,
  }) = _SelectionState;

  const SelectionState._();

  Map<String, dynamic>? get selectedGarment {
    for (final item in garments) {
      if ('${item['id'] ?? ''}' == selectedGarmentId) return item;
    }
    return garments.isNotEmpty ? garments.first : null;
  }

  String get currentCartKey => '${selectedGarmentId}_$selectedSize';

  bool get isCurrentInCart => addedCartKeys.contains(currentCartKey);

  bool get isCurrentSaved => savedGarmentIds.contains(selectedGarmentId);

  bool get hasToast =>
      toastTitle != null && toastTitle!.isNotEmpty && toastSize != null && toastSize!.isNotEmpty;
}
