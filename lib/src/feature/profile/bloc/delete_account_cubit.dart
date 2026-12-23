import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'delete_account_cubit.freezed.dart';

class DeleteAccountCubit extends Cubit<DeleteAccountState> {
  DeleteAccountCubit() : super(const DeleteAccountState());

  void toggleConfirmation() {
    emit(state.copyWith(isConfirmed: !state.isConfirmed));
  }
}

@freezed
sealed class DeleteAccountState with _$DeleteAccountState {
  const factory DeleteAccountState({@Default(false) bool isConfirmed}) = _DeleteAccountState;
}
