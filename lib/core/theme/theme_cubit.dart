import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/prefs_service.dart';

class ThemeCubit extends Cubit<ThemeState> {
  final PrefsService _prefsService;

  ThemeCubit(this._prefsService) : super(const ThemeState(ThemeMode.system));

  Future<void> loadTheme() async {
    final mode = await _prefsService.getThemeMode();
    emit(ThemeState(mode));
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _prefsService.setThemeMode(mode);
    emit(ThemeState(mode));
  }

  Future<void> toggleTheme() async {
    final newMode = state.themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    await setThemeMode(newMode);
  }
}

class ThemeState extends Equatable {
  final ThemeMode themeMode;

  const ThemeState(this.themeMode);

  @override
  List<Object?> get props => [themeMode];
}
