import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/prefs_service.dart';

class LocaleCubit extends Cubit<LocaleState> {
  final PrefsService _prefsService;

  LocaleCubit(this._prefsService) : super(const LocaleState(Locale('ar')));

  Future<void> loadLocale() async {
    final locale = await _prefsService.getLocale();
    emit(LocaleState(locale));
  }

  Future<void> setLocale(Locale locale) async {
    await _prefsService.setLocale(locale);
    emit(LocaleState(locale));
  }

  Future<void> toggleLocale() async {
    final newLocale = state.locale.languageCode == 'ar'
        ? const Locale('en')
        : const Locale('ar');
    await setLocale(newLocale);
  }
}

class LocaleState extends Equatable {
  final Locale locale;

  const LocaleState(this.locale);

  @override
  List<Object?> get props => [locale];
}
