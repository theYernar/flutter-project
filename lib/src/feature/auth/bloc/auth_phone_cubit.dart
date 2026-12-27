import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/core/utils/extensions/string_extension.dart';
import 'package:sartoria/src/feature/auth/data/auth_repository.dart';
import 'package:sartoria/src/feature/auth/model/auth_response_dto.dart';

part 'auth_phone_cubit.freezed.dart';

enum AuthPasswordTab { login, register }

class AuthPhoneCubit extends Cubit<AuthPhoneState> {
  AuthPhoneCubit({IAuthRepository? repository, bool? initialSmsEnabled})
    : _repository = repository,
      super(
        AuthPhoneState(isSmsEnabled: initialSmsEnabled ?? repository?.isSmsAuthEnabled ?? true),
      );

  static const int requiredLocalDigits = 10;
  static const int minPasswordLength = 8;

  final IAuthRepository? _repository;

  Future<void> loadSettings() async {
    final repo = _repository;
    if (repo == null) return;
    try {
      await repo.getSettings();
      if (isClosed) return;
      emit(state.copyWith(isSmsEnabled: repo.isSmsAuthEnabled));
    } on Object {
      // Fall back to current mode if settings endpoint is unavailable.
    }
  }

  void selectPasswordTab(AuthPasswordTab tab) {
    if (state.passwordTab == tab) return;
    emit(
      state.copyWith(
        passwordTab: tab,
        hasError: false,
        phoneErrorMessage: null,
        passwordErrorMessage: null,
        nameErrorMessage: null,
        submitErrorMessage: null,
      ),
    );
  }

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

  void onPasswordChanged(String value) {
    emit(
      state.copyWith(
        password: value,
        showPasswordError: false,
        passwordErrorMessage: null,
        submitErrorMessage: null,
      ),
    );
  }

  void onNameChanged(String value) {
    emit(state.copyWith(name: value, nameErrorMessage: null, submitErrorMessage: null));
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

  Future<bool> submitPasswordAuth() async {
    if (state.isSubmitting) return false;

    final isPhoneValid = state.isComplete;
    final isRegister = state.passwordTab == AuthPasswordTab.register;
    final isPasswordValid = isRegister
        ? state.password.length >= minPasswordLength
        : state.password.isNotEmpty;

    if (!isPhoneValid || !isPasswordValid) {
      emit(
        state.copyWith(
          hasError: !isPhoneValid,
          showPasswordError: !isPasswordValid,
          phoneErrorMessage: null,
          passwordErrorMessage: null,
          submitErrorMessage: null,
        ),
      );
      return false;
    }

    final repo = _repository;
    if (repo == null) return true;

    emit(
      state.copyWith(
        isSubmitting: true,
        hasError: false,
        showPasswordError: false,
        phoneErrorMessage: null,
        passwordErrorMessage: null,
        nameErrorMessage: null,
        submitErrorMessage: null,
      ),
    );

    try {
      if (isRegister) {
        await repo.registerWithPassword(
          channel: 'phone',
          phone: state.apiPhone,
          password: state.password,
          name: state.name.trim().isEmpty ? null : state.name.trim(),
        );
      } else {
        await repo.loginWithPassword(
          channel: 'phone',
          phone: state.apiPhone,
          password: state.password,
        );
      }
      if (isClosed) return false;
      emit(state.copyWith(isSubmitting: false));
      return true;
    } on Object catch (error) {
      if (isClosed) return false;
      final fields = fieldErrorsOf(error);
      final phoneErr = fields['phone'] ?? fields['channel'];
      final passwordErr = fields['password'];
      final nameErr = fields['name'];
      final hasFieldError = phoneErr != null || passwordErr != null || nameErr != null;
      emit(
        state.copyWith(
          isSubmitting: false,
          hasError: phoneErr != null,
          showPasswordError: passwordErr != null,
          phoneErrorMessage: phoneErr,
          passwordErrorMessage: passwordErr,
          nameErrorMessage: nameErr,
          submitErrorMessage: hasFieldError ? null : errorMessageOf(error),
        ),
      );
      return false;
    }
  }
}

@freezed
sealed class AuthPhoneState with _$AuthPhoneState {
  const factory AuthPhoneState({
    @Default('') String digits,
    @Default('') String password,
    @Default('') String name,
    @Default(true) bool isSmsEnabled,
    @Default(AuthPasswordTab.login) AuthPasswordTab passwordTab,
    @Default(false) bool hasError,
    @Default(false) bool showPasswordError,
    @Default(false) bool isSubmitting,
    String? phoneErrorMessage,
    String? passwordErrorMessage,
    String? nameErrorMessage,
    String? submitErrorMessage,
  }) = _AuthPhoneState;
}

extension AuthPhoneStateX on AuthPhoneState {
  bool get isComplete => digits.length == AuthPhoneCubit.requiredLocalDigits;

  String get apiPhone => '+7$digits';

  String get formattedPhone => apiPhone.formatAsPhone();
}
