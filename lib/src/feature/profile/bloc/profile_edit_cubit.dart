import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';

part 'profile_edit_cubit.freezed.dart';

class ProfileEditCubit extends Cubit<ProfileEditState> {
  ProfileEditCubit({
    this._repository,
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
  final IProfileRepository? _repository;
  Timer? _savedBannerTimer;

  void onFirstNameChanged(String value) {
    emit(
      state.copyWith(
        firstName: value,
        showFirstNameError: false,
        firstNameErrorMessage: null,
        submitErrorMessage: null,
        showSavedBanner: false,
      ),
    );
  }

  void onLastNameChanged(String value) {
    emit(state.copyWith(lastName: value, submitErrorMessage: null, showSavedBanner: false));
  }

  void onPhoneUpdated(String phone) {
    emit(state.copyWith(phone: phone, submitErrorMessage: null, showSavedBanner: false));
  }

  void onEmailChanged(String value) {
    emit(
      state.copyWith(
        email: value,
        showEmailError: false,
        emailErrorMessage: null,
        submitErrorMessage: null,
        showSavedBanner: false,
      ),
    );
  }

  void onBirthdayChanged(String value) {
    emit(
      state.copyWith(
        birthday: value,
        birthdayErrorMessage: null,
        submitErrorMessage: null,
        showSavedBanner: false,
      ),
    );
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
          firstNameErrorMessage: null,
          emailErrorMessage: null,
          submitErrorMessage: null,
          showSavedBanner: false,
        ),
      );
      return false;
    }

    emit(
      state.copyWith(
        showFirstNameError: false,
        showEmailError: false,
        firstNameErrorMessage: null,
        emailErrorMessage: null,
        birthdayErrorMessage: null,
        submitErrorMessage: null,
        showSavedBanner: true,
      ),
    );
    _scheduleHideSavedBanner();
    return true;
  }

  Future<bool> submitProfile() async {
    if (state.isSubmitting) return false;
    final isFirstNameValid = state.firstName.trim().isNotEmpty;
    final trimmedEmail = state.email.trim();
    final isEmailValid = trimmedEmail.isEmpty || _emailRegex.hasMatch(trimmedEmail);

    if (!isFirstNameValid || !isEmailValid) {
      emit(
        state.copyWith(
          showFirstNameError: !isFirstNameValid,
          showEmailError: !isEmailValid,
          firstNameErrorMessage: null,
          emailErrorMessage: null,
          submitErrorMessage: null,
          showSavedBanner: false,
        ),
      );
      return false;
    }

    final repo = _repository;
    if (repo == null) {
      return validateAndSave();
    }

    emit(
      state.copyWith(
        isSubmitting: true,
        showFirstNameError: false,
        showEmailError: false,
        firstNameErrorMessage: null,
        emailErrorMessage: null,
        birthdayErrorMessage: null,
        submitErrorMessage: null,
        showSavedBanner: false,
      ),
    );

    try {
      await repo.updateProfile(
        name: state.firstName.trim(),
        lastName: state.lastName.trim(),
        email: trimmedEmail,
        birthDate: state.birthday.trim(),
      );
      if (isClosed) return false;
      emit(state.copyWith(isSubmitting: false, showSavedBanner: true));
      _scheduleHideSavedBanner();
      return true;
    } on Object catch (error) {
      if (isClosed) return false;
      final fields = fieldErrorsOf(error);
      final nameErr = fields['name'];
      final emailErr = fields['email'];
      final birthdayErr = fields['birth_date'];
      final hasFieldError = nameErr != null || emailErr != null || birthdayErr != null;
      emit(
        state.copyWith(
          isSubmitting: false,
          showFirstNameError: nameErr != null,
          showEmailError: emailErr != null,
          firstNameErrorMessage: nameErr,
          emailErrorMessage: emailErr,
          birthdayErrorMessage: birthdayErr,
          submitErrorMessage: hasFieldError ? null : errorMessageOf(error),
        ),
      );
      return false;
    }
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
    @Default(false) bool isSubmitting,
    String? firstNameErrorMessage,
    String? emailErrorMessage,
    String? birthdayErrorMessage,
    String? submitErrorMessage,
  }) = _ProfileEditState;
}
