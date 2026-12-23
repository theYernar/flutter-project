import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/home/data/home_repository.dart';

part 'home_video_cubit.freezed.dart';

class HomeVideoCubit extends Cubit<HomeVideoState> {
  HomeVideoCubit({required this._repository, required this._videoId})
    : super(const HomeVideoState());

  final IHomeRepository _repository;
  final String _videoId;

  Future<void> loadVideo() async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true, failureMessage: null));

    try {
      final data = await _repository.getVideoDetail(_videoId);
      if (isClosed) return;
      emit(
        state.copyWith(
          isLoading: false,
          data: data,
          isLiked: data['is_liked'] == true,
          likesCount: (data['likes_count'] as int?) ?? 0,
        ),
      );
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, failureMessage: errorMessageOf(error)));
    }
  }

  void toggleMute() {
    emit(state.copyWith(isMuted: !state.isMuted));
  }

  void toggleLike() {
    final nextLiked = !state.isLiked;
    emit(
      state.copyWith(
        isLiked: nextLiked,
        likesCount: nextLiked ? state.likesCount + 1 : (state.likesCount - 1).clamp(0, 999999),
      ),
    );
  }
}

@freezed
sealed class HomeVideoState with _$HomeVideoState {
  const factory HomeVideoState({
    Map<String, dynamic>? data,
    @Default(true) bool isMuted,
    @Default(false) bool isLiked,
    @Default(0) int likesCount,
    @Default(false) bool isLoading,
    String? failureMessage,
  }) = _HomeVideoState;
}
