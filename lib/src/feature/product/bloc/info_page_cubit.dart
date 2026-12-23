import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/product/data/product_repository.dart';
import 'package:sartoria/src/feature/product/model/product_dto.dart';

part 'info_page_cubit.freezed.dart';

class InfoPageCubit extends Cubit<InfoPageState> {
  InfoPageCubit({required this._repository}) : super(const InfoPageState.initial());

  final IProductRepository _repository;

  Future<void> loadPage(String slug) async {
    if (state is _Loading) return;
    emit(const InfoPageState.loading());

    try {
      final page = await _repository.getPageBySlug(slug);
      if (isClosed) return;
      emit(InfoPageState.success(page: page));
    } on Object catch (error) {
      if (isClosed) return;
      emit(InfoPageState.failure(message: errorMessageOf(error)));
    }
  }
}

@freezed
sealed class InfoPageState with _$InfoPageState {
  const factory InfoPageState.initial() = _Initial;
  const factory InfoPageState.loading() = _Loading;
  const factory InfoPageState.success({required InfoPageDTO page}) = _Success;
  const factory InfoPageState.failure({required String message}) = _Failure;
}
