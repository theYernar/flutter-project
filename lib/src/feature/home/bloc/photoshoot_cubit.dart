import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/home/data/home_repository.dart';

part 'photoshoot_cubit.freezed.dart';

class PhotoshootCubit extends Cubit<PhotoshootState> {
  PhotoshootCubit({required this._repository, required this._shootId})
    : super(const PhotoshootState());

  final IHomeRepository _repository;
  final String _shootId;

  Future<void> loadPhotoshoot() async {
    emit(state.copyWith(isLoading: true, failureMessage: null));

    try {
      final data = await _repository.getPhotoshootDetail(_shootId);
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, data: data));
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, failureMessage: errorMessageOf(error)));
    }
  }
}

@freezed
sealed class PhotoshootState with _$PhotoshootState {
  const factory PhotoshootState({
    Map<String, dynamic>? data,
    @Default(false) bool isLoading,
    String? failureMessage,
  }) = _PhotoshootState;
}
