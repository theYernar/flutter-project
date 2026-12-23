import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';

part 'profile_returns_cubit.freezed.dart';

class ProfileReturnsCubit extends Cubit<ProfileReturnsState> {
  ProfileReturnsCubit({required this._repository, List<Map<String, dynamic>>? initialReturns})
    : super(
        ProfileReturnsState(returns: initialReturns ?? const [], hasLoaded: initialReturns != null),
      );

  final IProfileRepository _repository;

  Future<void> loadReturns() async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true, failureMessage: null));

    try {
      final data = await _repository.getProfileData();
      if (isClosed) return;
      final returns = (data['returns'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();
      emit(state.copyWith(returns: returns, isLoading: false, hasLoaded: true));
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, failureMessage: errorMessageOf(error)));
    }
  }
}

@freezed
sealed class ProfileReturnsState with _$ProfileReturnsState {
  const factory ProfileReturnsState({
    @Default([]) List<Map<String, dynamic>> returns,
    @Default(false) bool isLoading,
    @Default(false) bool hasLoaded,
    String? failureMessage,
  }) = _ProfileReturnsState;
}
