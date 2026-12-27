import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';

part 'delete_account_cubit.freezed.dart';

class DeleteAccountCubit extends Cubit<DeleteAccountState> {
  DeleteAccountCubit({this._repository}) : super(const DeleteAccountState());

  final IProfileRepository? _repository;

  void toggleConfirmation() {
    emit(state.copyWith(isConfirmed: !state.isConfirmed, errorMessage: null));
  }

  Future<bool> deleteAccount() async {
    if (!state.isConfirmed || state.isSubmitting) return false;
    final repo = _repository;
    if (repo == null) return true;

    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    try {
      await repo.deleteAccount();
      if (isClosed) return false;
      emit(state.copyWith(isSubmitting: false));
      return true;
    } on Object catch (error) {
      if (isClosed) return false;
      emit(state.copyWith(isSubmitting: false, errorMessage: errorMessageOf(error)));
      return false;
    }
  }
}

@freezed
sealed class DeleteAccountState with _$DeleteAccountState {
  const factory DeleteAccountState({
    @Default(false) bool isConfirmed,
    @Default(false) bool isSubmitting,
    String? errorMessage,
  }) = _DeleteAccountState;
}
