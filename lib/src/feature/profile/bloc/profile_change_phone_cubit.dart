import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/core/utils/extensions/string_extension.dart';
import 'package:sartoria/src/feature/auth/bloc/auth_otp_cubit.dart';
import 'package:sartoria/src/feature/auth/bloc/auth_phone_cubit.dart';
import 'package:sartoria/src/feature/auth/model/auth_response_dto.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';

part 'profile_change_phone_cubit.freezed.dart';

class ProfileChangePhoneCubit extends Cubit<ProfileChangePhoneState> {
  ProfileChangePhoneCubit({
    this._repository,
    int initialSeconds = AuthOtpCubit.resendDurationSeconds,
    int codeLength = AuthOtpCubit.defaultCodeLength,
  }) : super(ProfileChangePhoneState(secondsRemaining: initialSeconds, codeLength: codeLength));

  final IProfileRepository? _repository;
  Timer? _timer;

  void startCountdown([int seconds = AuthOtpCubit.resendDurationSeconds]) {
    emit(state.copyWith(secondsRemaining: seconds));
    if (seconds > 0) {
      _startTimer();
    }
  }

  void onDigitsChanged(String digits) {
    final normalized = digits.replaceAll(RegExp(r'\D'), '');
    final clamped = normalized.length > AuthPhoneCubit.requiredLocalDigits
        ? normalized.substring(0, AuthPhoneCubit.requiredLocalDigits)
        : normalized;
    emit(state.copyWith(digits: clamped, hasPhoneError: false, errorMessage: null));
  }

  void onCodeChanged(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    final maxLen = state.codeLength;
    final clamped = digits.length > maxLen ? digits.substring(0, maxLen) : digits;
    emit(state.copyWith(code: clamped, hasCodeError: false, errorMessage: null));
  }

  Future<PhoneCodeResponseDTO?> sendCode() async {
    if (state.isSubmitting) return null;
    if (!state.isPhoneComplete) {
      emit(state.copyWith(hasPhoneError: true, errorMessage: null));
      return null;
    }

    final repo = _repository;
    if (repo == null) {
      return PhoneCodeResponseDTO(
        resendIn: AuthOtpCubit.resendDurationSeconds,
        codeLength: AuthOtpCubit.defaultCodeLength,
        phone: state.formattedPhone,
      );
    }

    emit(state.copyWith(isSubmitting: true, hasPhoneError: false, errorMessage: null));
    try {
      final response = await repo.sendNewPhoneCode(phone: state.apiPhone);
      if (isClosed) return null;
      emit(state.copyWith(isSubmitting: false));
      return response;
    } on Object catch (error) {
      if (isClosed) return null;
      final fields = fieldErrorsOf(error);
      emit(
        state.copyWith(
          isSubmitting: false,
          hasPhoneError: true,
          errorMessage: fields['phone'] ?? errorMessageOf(error),
        ),
      );
      return null;
    }
  }

  Future<String?> verifyCode({required String phone}) async {
    if (state.isSubmitting) return null;
    if (state.code.length < state.codeLength) {
      emit(state.copyWith(hasCodeError: true, errorMessage: null));
      return null;
    }

    final repo = _repository;
    if (repo == null) {
      if (state.code == AuthOtpCubit.invalidDemoCode) {
        emit(state.copyWith(hasCodeError: true, errorMessage: null));
        return null;
      }
      return phone;
    }

    emit(state.copyWith(isSubmitting: true, hasCodeError: false, errorMessage: null));
    try {
      final confirmedPhone = await repo.verifyNewPhoneCode(phone: phone, code: state.code);
      if (isClosed) return null;
      emit(state.copyWith(isSubmitting: false));
      return confirmedPhone;
    } on Object catch (error) {
      if (isClosed) return null;
      final fields = fieldErrorsOf(error);
      emit(
        state.copyWith(
          isSubmitting: false,
          hasCodeError: true,
          errorMessage: fields['code'] ?? fields['phone'] ?? errorMessageOf(error),
        ),
      );
      return null;
    }
  }

  Future<void> resendCode({required String phone}) async {
    if (!state.canResend || state.isSubmitting) return;
    final repo = _repository;
    if (repo == null) {
      startCountdown();
      return;
    }

    emit(state.copyWith(isSubmitting: true, hasCodeError: false, errorMessage: null));
    try {
      final response = await repo.sendNewPhoneCode(phone: phone);
      if (isClosed) return;
      emit(state.copyWith(isSubmitting: false));
      startCountdown(response.resendIn ?? AuthOtpCubit.resendDurationSeconds);
    } on Object catch (error) {
      if (isClosed) return;
      emit(
        state.copyWith(
          isSubmitting: false,
          hasCodeError: true,
          errorMessage: errorMessageOf(error),
        ),
      );
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (isClosed) {
        timer.cancel();
        return;
      }
      if (state.secondsRemaining <= 1) {
        timer.cancel();
        emit(state.copyWith(secondsRemaining: 0));
        return;
      }
      emit(state.copyWith(secondsRemaining: state.secondsRemaining - 1));
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}

@freezed
sealed class ProfileChangePhoneState with _$ProfileChangePhoneState {
  const factory ProfileChangePhoneState({
    @Default('') String digits,
    @Default('') String code,
    @Default(AuthOtpCubit.resendDurationSeconds) int secondsRemaining,
    @Default(AuthOtpCubit.defaultCodeLength) int codeLength,
    @Default(false) bool hasPhoneError,
    @Default(false) bool hasCodeError,
    @Default(false) bool isSubmitting,
    String? errorMessage,
  }) = _ProfileChangePhoneState;
}

extension ProfileChangePhoneStateX on ProfileChangePhoneState {
  bool get isPhoneComplete => digits.length == AuthPhoneCubit.requiredLocalDigits;

  String get apiPhone => '+7$digits';

  String get formattedPhone => apiPhone.formatAsPhone();

  bool get canResend => secondsRemaining == 0;

  String get formattedCountdown {
    final minutes = (secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final seconds = (secondsRemaining % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
