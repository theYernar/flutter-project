import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit({Locale initialLocale = const Locale('ru')}) : super(initialLocale);

  void setLocale(Locale locale) {
    if (state.languageCode == locale.languageCode) return;
    emit(locale);
  }
}
