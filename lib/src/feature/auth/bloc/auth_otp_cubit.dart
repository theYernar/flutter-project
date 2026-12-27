import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/auth/data/auth_repository.dart';
import 'package:sartoria/src/feature/auth/model/auth_response_dto.dart';

part 'auth_otp_cubit.freezed.dart';

class AuthOtpCubit extends Cubit<AuthOtpState> {
  AuthOtpCubit({
    this._repository,
    int initialSeconds = resendDurationSeconds,
    int codeLength = defaultCodeLength,
  }) : super(AuthOtpState(secondsRemaining: initialSeconds, codeLength: codeLength)) {
    if (initialSeconds > 0) {
      _startTimer();
    }
  }

  static const int defaultCodeLength = 4;
  static const int codeLength = defaultCodeLength;
  static const int resendDurationSeconds = 45;
  static const String invalidDemoCode = '4821';

  final IAuthRepository? _repository;
  Timer? _timer;

  void onCodeChanged(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    final maxLen = state.codeLength;
    final clamped = digits.length > maxLen ? digits.substring(0, maxLen) : digits;
    emit(state.copyWith(code: clamped, hasError: false, errorMessage: null));
  }

  bool validateAndSubmit() {
    if (state.code.length < state.codeLength || state.code == invalidDemoCode) {
      emit(state.copyWith(hasError: true, errorMessage: null));
      return false;
    }

    if (state.hasError) {
      emit(state.copyWith(hasError: false, errorMessage: null));
    }

    return true;
  }

  Future<PhoneVerifyResponseDTO?> verifyCode({required String phone}) async {
    if (state.isSubmitting) return null;
    if (state.code.length < state.codeLength) {
      emit(state.copyWith(hasError: true, errorMessage: null));
      return null;
    }

    final repo = _repository;
    if (repo == null) {
      if (!validateAndSubmit()) return null;
      return const PhoneVerifyResponseDTO(registered: false, registrationToken: '');
    }

    emit(state.copyWith(isSubmitting: true, hasError: false, errorMessage: null));
    try {
      final response = await repo.verifyPhoneCode(phone: phone, code: state.code);
      if (isClosed) return null;
      emit(state.copyWith(isSubmitting: false));
      return response;
    } on Object catch (error) {
      if (isClosed) return null;
      final fields = fieldErrorsOf(error);
      emit(
        state.copyWith(
          isSubmitting: false,
          hasError: true,
          errorMessage: fields['code'] ?? fields['phone'] ?? errorMessageOf(error),
        ),
      );
      return null;
    }
  }

  Future<void> resendCode({String? phone}) async {
    if (!state.canResend || state.isSubmitting) return;

    final repo = _repository;
    if (repo != null && phone != null && phone.trim().isNotEmpty) {
      emit(state.copyWith(isSubmitting: true, hasError: false, errorMessage: null));
      try {
        final response = await repo.sendPhoneCode(phone: phone);
        if (isClosed) return;
        final nextSeconds = response.resendIn ?? resendDurationSeconds;
        emit(
          state.copyWith(
            isSubmitting: false,
            secondsRemaining: nextSeconds > 0 ? nextSeconds : resendDurationSeconds,
            hasError: false,
            errorMessage: null,
          ),
        );
        _startTimer();
        return;
      } on Object catch (error) {
        if (isClosed) return;
        final retryAfter = retryAfterSecondsOf(error);
        emit(
          state.copyWith(
            isSubmitting: false,
            hasError: true,
            errorMessage: errorMessageOf(error),
            secondsRemaining: retryAfter ?? state.secondsRemaining,
          ),
        );
        if (retryAfter != null && retryAfter > 0) {
          _startTimer();
        }
        return;
      }
    }

    emit(
      state.copyWith(secondsRemaining: resendDurationSeconds, hasError: false, errorMessage: null),
    );
    _startTimer();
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
sealed class AuthOtpState with _$AuthOtpState {
  const factory AuthOtpState({
    @Default('') String code,
    @Default(AuthOtpCubit.resendDurationSeconds) int secondsRemaining,
    @Default(AuthOtpCubit.defaultCodeLength) int codeLength,
    @Default(false) bool hasError,
    @Default(false) bool isSubmitting,
    String? errorMessage,
  }) = _AuthOtpState;
}

extension AuthOtpStateX on AuthOtpState {
  bool get canResend => secondsRemaining == 0;

  String get formattedCountdown {
    final minutes = (secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final seconds = (secondsRemaining % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
