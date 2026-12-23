import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/home/data/home_repository.dart';

part 'home_sale_cubit.freezed.dart';

class HomeSaleCubit extends Cubit<HomeSaleState> {
  HomeSaleCubit({required this._repository}) : super(const HomeSaleState.initial());

  final IHomeRepository _repository;

  Future<void> loadSale({String? filter}) async {
    final targetFilter = filter ?? state.selectedFilter;
    if (state is _Loading && state.selectedFilter == targetFilter) return;
    final previousData = state.data;

    emit(HomeSaleState.loading(selectedFilter: targetFilter, data: previousData));

    try {
      final result = await _repository.getSaleData(filter: targetFilter);
      if (isClosed) return;
      emit(HomeSaleState.success(selectedFilter: targetFilter, data: result));
    } on Object catch (error) {
      if (isClosed) return;
      emit(
        HomeSaleState.failure(
          message: errorMessageOf(error),
          selectedFilter: targetFilter,
          data: previousData,
        ),
      );
    }
  }

  Future<void> selectFilter(String filterId) async {
    if (filterId == state.selectedFilter && state is _Success) return;
    await loadSale(filter: filterId);
  }
}

@freezed
sealed class HomeSaleState with _$HomeSaleState {
  const HomeSaleState._();

  const factory HomeSaleState.initial({
    @Default('all') String selectedFilter,
    Map<String, dynamic>? data,
  }) = _Initial;

  const factory HomeSaleState.loading({
    @Default('all') String selectedFilter,
    Map<String, dynamic>? data,
  }) = _Loading;

  const factory HomeSaleState.success({
    required String selectedFilter,
    required Map<String, dynamic> data,
  }) = _Success;

  const factory HomeSaleState.failure({
    required String message,
    @Default('all') String selectedFilter,
    Map<String, dynamic>? data,
  }) = _Failure;
}
