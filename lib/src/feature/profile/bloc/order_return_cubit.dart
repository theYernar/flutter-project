import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_return_cubit.freezed.dart';

enum OrderReturnReason { wrongSize, styleOrColor, defect, other }

enum OrderReturnHandoff { courier, boutique }

class OrderReturnCubit extends Cubit<OrderReturnState> {
  OrderReturnCubit({Set<String> initialSelectedItemIds = const {}})
    : super(OrderReturnState(selectedItemIds: initialSelectedItemIds));

  void toggleItem(String itemId) {
    final next = Set<String>.from(state.selectedItemIds);
    if (!next.add(itemId)) {
      next.remove(itemId);
    }
    emit(state.copyWith(selectedItemIds: next));
  }

  void selectReason(OrderReturnReason reason) {
    if (state.reason == reason) return;
    emit(state.copyWith(reason: reason));
  }

  void selectHandoff(OrderReturnHandoff handoff) {
    if (state.handoff == handoff) return;
    emit(state.copyWith(handoff: handoff));
  }
}

@freezed
sealed class OrderReturnState with _$OrderReturnState {
  const factory OrderReturnState({
    @Default(<String>{}) Set<String> selectedItemIds,
    @Default(OrderReturnReason.wrongSize) OrderReturnReason reason,
    @Default(OrderReturnHandoff.courier) OrderReturnHandoff handoff,
  }) = _OrderReturnState;
}
