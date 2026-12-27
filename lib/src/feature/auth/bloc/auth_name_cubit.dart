import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/auth/data/auth_repository.dart';

part 'auth_name_cubit.freezed.dart';

class AuthNameCubit extends Cubit<AuthNameState> {
  AuthNameCubit({this._repository}) : super(const AuthNameState());

  final IAuthRepository? _repository;

  void onNameChanged(String value) {
    emit(
      state.copyWith(
        name: value,
        showNameError: false,
        nameErrorMessage: null,
        submitErrorMessage: null,
      ),
    );
  }

  void toggleConsent() {
    final next = !state.isConsentAccepted;
    emit(
      state.copyWith(
        isConsentAccepted: next,
        showConsentError: !next && state.showConsentError,
        submitErrorMessage: null,
      ),
    );
  }

  bool validateAndSubmit() {
    final isNameValid = state.name.trim().isNotEmpty;
    final isConsentValid = state.isConsentAccepted;
    emit(
      state.copyWith(
        showNameError: !isNameValid,
        showConsentError: !isConsentValid,
        nameErrorMessage: null,
        submitErrorMessage: null,
      ),
    );
    return isNameValid && isConsentValid;
  }

  Future<bool> submitRegistration({required String registrationToken}) async {
    if (state.isSubmitting) return false;
    if (!validateAndSubmit()) return false;

    final repo = _repository;
    if (repo == null) return true;

    emit(state.copyWith(isSubmitting: true, nameErrorMessage: null, submitErrorMessage: null));
    try {
      await repo.registerWithPhone(registrationToken: registrationToken, name: state.name.trim());
      if (isClosed) return false;
      emit(state.copyWith(isSubmitting: false));
      return true;
    } on Object catch (error) {
      if (isClosed) return false;
      final fields = fieldErrorsOf(error);
      final nameErr = fields['name'];
      emit(
        state.copyWith(
          isSubmitting: false,
          showNameError: nameErr != null,
          nameErrorMessage: nameErr,
          submitErrorMessage: nameErr == null ? errorMessageOf(error) : null,
        ),
      );
      return false;
    }
  }
}

@freezed
sealed class AuthNameState with _$AuthNameState {
  const factory AuthNameState({
    @Default('') String name,
    @Default(false) bool isConsentAccepted,
    @Default(false) bool showNameError,
    @Default(false) bool showConsentError,
    @Default(false) bool isSubmitting,
    String? nameErrorMessage,
    String? submitErrorMessage,
  }) = _AuthNameState;
}
