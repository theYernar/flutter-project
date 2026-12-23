import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/home/data/home_repository.dart';

part 'home_cubit.freezed.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required this._repository}) : super(const HomeState.initial());

  final IHomeRepository _repository;

  Future<void> loadHome({String? category}) async {
    final targetCategory = category ?? state.selectedCategory;
    if (state is _Loading && state.selectedCategory == targetCategory) return;
    final previousData = state.data;

    emit(HomeState.loading(selectedCategory: targetCategory, data: previousData));

    try {
      final result = await _repository.getHomeData(category: targetCategory);
      if (isClosed) return;
      emit(HomeState.success(selectedCategory: targetCategory, data: result));
    } on Object catch (error) {
      if (isClosed) return;
      emit(
        HomeState.failure(
          message: errorMessageOf(error),
          selectedCategory: targetCategory,
          data: previousData,
        ),
      );
    }
  }

  Future<void> selectCategory(String categoryId) async {
    if (categoryId == state.selectedCategory && state is _Success) return;
    await loadHome(category: categoryId);
  }
}

@freezed
sealed class HomeState with _$HomeState {
  const HomeState._();

  const factory HomeState.initial({
    @Default('women') String selectedCategory,
    Map<String, dynamic>? data,
  }) = _Initial;

  const factory HomeState.loading({
    @Default('women') String selectedCategory,
    Map<String, dynamic>? data,
  }) = _Loading;

  const factory HomeState.success({
    required String selectedCategory,
    required Map<String, dynamic> data,
  }) = _Success;

  const factory HomeState.failure({
    required String message,
    @Default('women') String selectedCategory,
    Map<String, dynamic>? data,
  }) = _Failure;
}
