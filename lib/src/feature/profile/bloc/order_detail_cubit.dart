import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';

part 'order_detail_cubit.freezed.dart';

class OrderDetailCubit extends Cubit<OrderDetailState> {
  OrderDetailCubit({required Map<String, dynamic> initialOrder, this._repository})
    : super(OrderDetailState(order: initialOrder));

  final IProfileRepository? _repository;

  String get _reference => '${state.order['reference'] ?? state.order['order_number'] ?? ''}';

  Future<void> loadDetail() async {
    final repo = _repository;
    if (repo == null || _reference.isEmpty || state.isLoading) return;
    emit(state.copyWith(isLoading: true, actionErrorMessage: null));

    try {
      final updated = await repo.getOrderDetail(_reference);
      if (isClosed) return;
      emit(state.copyWith(order: updated, isLoading: false));
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, actionErrorMessage: errorMessageOf(error)));
    }
  }

  Future<bool> cancelOrder() async {
    final repo = _repository;
    if (repo == null || _reference.isEmpty || state.isCancelling) return false;
    emit(state.copyWith(isCancelling: true, actionErrorMessage: null));

    try {
      final updated = await repo.cancelOrder(_reference);
      if (isClosed) return false;
      emit(state.copyWith(order: updated, isCancelling: false));
      return true;
    } on Object catch (error) {
      if (isClosed) return false;
      emit(state.copyWith(isCancelling: false, actionErrorMessage: errorMessageOf(error)));
      return false;
    }
  }
}

@freezed
sealed class OrderDetailState with _$OrderDetailState {
  const factory OrderDetailState({
    required Map<String, dynamic> order,
    @Default(false) bool isLoading,
    @Default(false) bool isCancelling,
    String? actionErrorMessage,
  }) = _OrderDetailState;
}
