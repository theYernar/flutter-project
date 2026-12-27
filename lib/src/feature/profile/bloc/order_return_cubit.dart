import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';
import 'package:sartoria/src/feature/profile/model/account_return_dto.dart';

part 'order_return_cubit.freezed.dart';

enum OrderReturnReason { wrongSize, styleOrColor, defect, other }

enum OrderReturnHandoff { courier, boutique }

class OrderReturnCubit extends Cubit<OrderReturnState> {
  OrderReturnCubit({this._repository, Set<String> initialSelectedItemIds = const {}})
    : super(OrderReturnState(selectedItemIds: initialSelectedItemIds));

  final IProfileRepository? _repository;

  void toggleItem(String itemId) {
    final next = Set<String>.from(state.selectedItemIds);
    if (!next.add(itemId)) {
      next.remove(itemId);
    }
    emit(state.copyWith(selectedItemIds: next, errorMessage: null));
  }

  void selectReason(OrderReturnReason reason) {
    if (state.reason == reason) return;
    emit(state.copyWith(reason: reason, errorMessage: null));
  }

  void selectHandoff(OrderReturnHandoff handoff) {
    if (state.handoff == handoff) return;
    emit(state.copyWith(handoff: handoff, errorMessage: null));
  }

  Future<bool> submitReturn({
    required String orderReference,
    required List<Map<String, dynamic>> selectedItems,
  }) async {
    if (state.isSubmitting) return false;
    final repo = _repository;
    if (repo == null || orderReference.isEmpty) return true;

    final requestItems = <CreateReturnItemDTO>[];
    for (final item in selectedItems) {
      final rawId = item['numeric_id'] ?? int.tryParse('${item['id'] ?? ''}');
      final itemId = rawId is int ? rawId : int.tryParse('$rawId');
      if (itemId == null) continue;
      final qty = (item['returnable_quantity'] as int?) ?? (item['quantity'] as int?) ?? 1;
      requestItems.add(CreateReturnItemDTO(itemId: itemId, quantity: qty > 0 ? qty : 1));
    }

    if (requestItems.isEmpty) {
      return true;
    }

    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    try {
      await repo.createReturn(
        orderReference: orderReference,
        items: requestItems,
        reason: _apiReasonValue(state.reason),
        handover: _apiHandoverValue(state.handoff),
      );
      if (isClosed) return false;
      emit(state.copyWith(isSubmitting: false));
      return true;
    } on Object catch (error) {
      if (isClosed) return false;
      emit(state.copyWith(isSubmitting: false, errorMessage: errorMessageOf(error)));
      return false;
    }
  }

  String _apiReasonValue(OrderReturnReason reason) => switch (reason) {
    OrderReturnReason.wrongSize => 'size',
    OrderReturnReason.styleOrColor => 'style',
    OrderReturnReason.defect => 'defect',
    OrderReturnReason.other => 'other',
  };

  String _apiHandoverValue(OrderReturnHandoff handoff) => switch (handoff) {
    OrderReturnHandoff.courier => 'courier',
    OrderReturnHandoff.boutique => 'boutique',
  };
}

@freezed
sealed class OrderReturnState with _$OrderReturnState {
  const factory OrderReturnState({
    @Default(<String>{}) Set<String> selectedItemIds,
    @Default(OrderReturnReason.wrongSize) OrderReturnReason reason,
    @Default(OrderReturnHandoff.courier) OrderReturnHandoff handoff,
    @Default(false) bool isSubmitting,
    String? errorMessage,
  }) = _OrderReturnState;
}
