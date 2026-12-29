import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/core/utils/extensions/string_extension.dart';
import 'package:sartoria/src/feature/auth/data/auth_repository.dart';
import 'package:sartoria/src/feature/auth/model/auth_response_dto.dart';

part 'auth_phone_cubit.freezed.dart';

class AuthPhoneCubit extends Cubit<AuthPhoneState> {
  AuthPhoneCubit({this._repository}) : super(const AuthPhoneState());

  static const int requiredLocalDigits = 10;

  final IAuthRepository? _repository;

  void onDigitsChanged(String digits) {
    final normalized = digits.replaceAll(RegExp(r'\D'), '');
    final clamped = normalized.length > requiredLocalDigits
        ? normalized.substring(0, requiredLocalDigits)
        : normalized;
    emit(
      state.copyWith(
        digits: clamped,
        hasError: false,
        phoneErrorMessage: null,
        submitErrorMessage: null,
      ),
    );
  }

  bool validateAndSubmit() {
    if (!state.isComplete) {
      emit(state.copyWith(hasError: true));
      return false;
    }

    if (state.hasError) {
      emit(state.copyWith(hasError: false, phoneErrorMessage: null));
    }

    return true;
  }

  Future<PhoneCodeResponseDTO?> submitSmsPhone() async {
    if (state.isSubmitting) return null;
    if (!validateAndSubmit()) return null;

    final repo = _repository;
    if (repo == null) {
      return PhoneCodeResponseDTO(resendIn: 45, codeLength: 4, phone: state.formattedPhone);
    }

    emit(state.copyWith(isSubmitting: true, phoneErrorMessage: null, submitErrorMessage: null));
    try {
      final response = await repo.sendPhoneCode(phone: state.apiPhone);
      if (isClosed) return null;
      emit(state.copyWith(isSubmitting: false));
      return response;
    } on Object catch (error) {
      if (isClosed) return null;
      final fields = fieldErrorsOf(error);
      final phoneErr = fields['phone'];
      emit(
        state.copyWith(
          isSubmitting: false,
          hasError: phoneErr != null,
          phoneErrorMessage: phoneErr,
          submitErrorMessage: phoneErr == null ? errorMessageOf(error) : null,
        ),
      );
      return null;
    }
  }
}

@freezed
sealed class AuthPhoneState with _$AuthPhoneState {
  const factory AuthPhoneState({
    @Default('') String digits,
    @Default(false) bool hasError,
    @Default(false) bool isSubmitting,
    String? phoneErrorMessage,
    String? submitErrorMessage,
  }) = _AuthPhoneState;
}

extension AuthPhoneStateX on AuthPhoneState {
  bool get isComplete => digits.length == AuthPhoneCubit.requiredLocalDigits;

  String get apiPhone => '+7$digits';

  String get formattedPhone => apiPhone.formatAsPhone();
}
