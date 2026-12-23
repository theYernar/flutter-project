import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/extensions/string_extension.dart';

part 'auth_phone_cubit.freezed.dart';

class AuthPhoneCubit extends Cubit<AuthPhoneState> {
  AuthPhoneCubit() : super(const AuthPhoneState());

  static const int requiredLocalDigits = 10;

  void onDigitsChanged(String digits) {
    final normalized = digits.replaceAll(RegExp(r'\D'), '');
    final clamped = normalized.length > requiredLocalDigits
        ? normalized.substring(0, requiredLocalDigits)
        : normalized;
    emit(state.copyWith(digits: clamped, hasError: false));
  }

  bool validateAndSubmit() {
    if (!state.isComplete) {
      emit(state.copyWith(hasError: true));
      return false;
    }

    if (state.hasError) {
      emit(state.copyWith(hasError: false));
    }

    return true;
  }
}

@freezed
sealed class AuthPhoneState with _$AuthPhoneState {
  const factory AuthPhoneState({@Default('') String digits, @Default(false) bool hasError}) =
      _AuthPhoneState;
}

extension AuthPhoneStateX on AuthPhoneState {
  bool get isComplete => digits.length == AuthPhoneCubit.requiredLocalDigits;

  String get formattedPhone => '+7$digits'.formatAsPhone();
}
