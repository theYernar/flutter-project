import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_edit_cubit.freezed.dart';

class ProfileEditCubit extends Cubit<ProfileEditState> {
  ProfileEditCubit({
    String firstName = '',
    String lastName = '',
    String phone = '',
    String email = '',
    String birthday = '',
  }) : super(
         ProfileEditState(
           firstName: firstName,
           lastName: lastName,
           phone: phone,
           email: email,
           birthday: birthday,
         ),
       );

  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  Timer? _savedBannerTimer;

  void onFirstNameChanged(String value) {
    emit(state.copyWith(firstName: value, showFirstNameError: false, showSavedBanner: false));
  }

  void onLastNameChanged(String value) {
    emit(state.copyWith(lastName: value, showSavedBanner: false));
  }

  void onPhoneUpdated(String phone) {
    emit(state.copyWith(phone: phone, showSavedBanner: false));
  }

  void onEmailChanged(String value) {
    emit(state.copyWith(email: value, showEmailError: false, showSavedBanner: false));
  }

  void onBirthdayChanged(String value) {
    emit(state.copyWith(birthday: value, showSavedBanner: false));
  }

  bool validateAndSave() {
    final isFirstNameValid = state.firstName.trim().isNotEmpty;
    final trimmedEmail = state.email.trim();
    final isEmailValid = trimmedEmail.isEmpty || _emailRegex.hasMatch(trimmedEmail);

    if (!isFirstNameValid || !isEmailValid) {
      emit(
        state.copyWith(
          showFirstNameError: !isFirstNameValid,
          showEmailError: !isEmailValid,
          showSavedBanner: false,
        ),
      );
      return false;
    }

    emit(state.copyWith(showFirstNameError: false, showEmailError: false, showSavedBanner: true));
    _scheduleHideSavedBanner();
    return true;
  }

  void _scheduleHideSavedBanner() {
    _savedBannerTimer?.cancel();
    _savedBannerTimer = Timer(const Duration(seconds: 3), () {
      if (isClosed) return;
      emit(state.copyWith(showSavedBanner: false));
    });
  }

  @override
  Future<void> close() {
    _savedBannerTimer?.cancel();
    return super.close();
  }
}

@freezed
sealed class ProfileEditState with _$ProfileEditState {
  const factory ProfileEditState({
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String phone,
    @Default('') String email,
    @Default('') String birthday,
    @Default(false) bool showFirstNameError,
    @Default(false) bool showEmailError,
    @Default(false) bool showSavedBanner,
  }) = _ProfileEditState;
}
