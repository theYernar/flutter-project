import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';

part 'profile_cubit.freezed.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({required this._repository}) : super(const ProfileState.initial());

  final IProfileRepository _repository;

  Future<void> loadProfile() async {
    final previousData = state.data;
    emit(ProfileState.loading(data: previousData));

    try {
      final result = await _repository.getProfileData();
      if (isClosed) return;
      emit(ProfileState.success(data: result));
    } on Object catch (error) {
      if (isClosed) return;
      emit(ProfileState.failure(message: errorMessageOf(error), data: previousData));
    }
  }
}

@freezed
sealed class ProfileState with _$ProfileState {
  const ProfileState._();

  const factory ProfileState.initial({Map<String, dynamic>? data}) = _Initial;

  const factory ProfileState.loading({Map<String, dynamic>? data}) = _Loading;

  const factory ProfileState.success({required Map<String, dynamic> data}) = _Success;

  const factory ProfileState.failure({required String message, Map<String, dynamic>? data}) =
      _Failure;
}
