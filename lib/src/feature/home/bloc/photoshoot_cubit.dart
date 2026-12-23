import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/home/data/home_repository.dart';

part 'photoshoot_cubit.freezed.dart';

class PhotoshootCubit extends Cubit<PhotoshootState> {
  PhotoshootCubit({required this._repository, required this._shootId})
    : super(const PhotoshootState.initial());

  final IHomeRepository _repository;
  final String _shootId;

  Future<void> loadPhotoshoot() async {
    if (state is _Loading) return;
    emit(const PhotoshootState.loading());

    try {
      final data = await _repository.getPhotoshootDetail(_shootId);
      if (isClosed) return;
      emit(PhotoshootState.success(data: data));
    } on Object catch (error) {
      if (isClosed) return;
      emit(PhotoshootState.failure(message: errorMessageOf(error)));
    }
  }
}

@freezed
sealed class PhotoshootState with _$PhotoshootState {
  const factory PhotoshootState.initial() = _Initial;
  const factory PhotoshootState.loading() = _Loading;
  const factory PhotoshootState.success({required Map<String, dynamic> data}) = _Success;
  const factory PhotoshootState.failure({required String message}) = _Failure;
}
