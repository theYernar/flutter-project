import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_name_cubit.freezed.dart';

class AuthNameCubit extends Cubit<AuthNameState> {
  AuthNameCubit() : super(const AuthNameState());

  void onNameChanged(String value) {
    emit(state.copyWith(name: value, showNameError: false));
  }

  void toggleConsent() {
    final next = !state.isConsentAccepted;
    emit(
      state.copyWith(isConsentAccepted: next, showConsentError: !next && state.showConsentError),
    );
  }

  bool validateAndSubmit() {
    final isNameValid = state.name.trim().isNotEmpty;
    final isConsentValid = state.isConsentAccepted;
    emit(state.copyWith(showNameError: !isNameValid, showConsentError: !isConsentValid));
    return isNameValid && isConsentValid;
  }
}

@freezed
sealed class AuthNameState with _$AuthNameState {
  const factory AuthNameState({
    @Default('') String name,
    @Default(false) bool isConsentAccepted,
    @Default(false) bool showNameError,
    @Default(false) bool showConsentError,
  }) = _AuthNameState;
}
