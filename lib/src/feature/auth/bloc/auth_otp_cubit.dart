import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_otp_cubit.freezed.dart';

class AuthOtpCubit extends Cubit<AuthOtpState> {
  AuthOtpCubit({int initialSeconds = resendDurationSeconds})
    : super(AuthOtpState(secondsRemaining: initialSeconds)) {
    if (initialSeconds > 0) {
      _startTimer();
    }
  }

  static const int codeLength = 4;
  static const int resendDurationSeconds = 45;
  static const String invalidDemoCode = '4821';

  Timer? _timer;

  void onCodeChanged(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    final clamped = digits.length > codeLength ? digits.substring(0, codeLength) : digits;
    emit(state.copyWith(code: clamped, hasError: false));
  }

  bool validateAndSubmit() {
    if (state.code.length < codeLength || state.code == invalidDemoCode) {
      emit(state.copyWith(hasError: true));
      return false;
    }

    if (state.hasError) {
      emit(state.copyWith(hasError: false));
    }

    return true;
  }

  void resendCode() {
    if (!state.canResend) return;
    emit(state.copyWith(secondsRemaining: resendDurationSeconds, hasError: false));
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
    @Default(false) bool hasError,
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
