import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:mudawanat_aleibadat/src/core/di/injection_container.dart';
import 'package:mudawanat_aleibadat/src/core/repos/i_local_storage_repo.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  final ILocalStorageRepo _localStorageRepo;

  ThemeCubit({ILocalStorageRepo? localStorageRepo})
      : _localStorageRepo = localStorageRepo ?? sl<ILocalStorageRepo>(),
        super(
          ThemeState(
            brightness: (localStorageRepo ?? sl<ILocalStorageRepo>())
                .getBrightness()
                .dataOrNull ?? Brightness.dark,
            color: (localStorageRepo ?? sl<ILocalStorageRepo>())
                .getColor()
                .dataOrNull ?? Colors.brown,
            useMaterial3: (localStorageRepo ?? sl<ILocalStorageRepo>())
                .getUseMaterial3()
                .dataOrNull ?? true,
            useOldTheme: (localStorageRepo ?? sl<ILocalStorageRepo>())
                .getUseOldTheme()
                .dataOrNull ?? false,
            locale: (localStorageRepo ?? sl<ILocalStorageRepo>())
                .getLocale()
                .dataOrNull,
          ),
        );

  Future<void> changeBrightness(Brightness brightness) async {
    final result = await _localStorageRepo.setBrightness(brightness);
    if (result.isSuccess) {
      emit(state.copyWith(brightness: brightness));
    }
  }

  Future<void> changeUseMaterial3(bool useMaterial3) async {
    final result = await _localStorageRepo.setUseMaterial3(useMaterial3);
    if (result.isSuccess) {
      emit(state.copyWith(useMaterial3: useMaterial3));
    }
  }

  Future<void> changeUseOldTheme(bool useOldTheme) async {
    final result = await _localStorageRepo.setUseOldTheme(useOldTheme);
    if (result.isSuccess) {
      emit(state.copyWith(useOldTheme: useOldTheme));
    }
  }

  Future<void> changeColor(Color color) async {
    final result = await _localStorageRepo.setColor(color);
    if (result.isSuccess) {
      emit(state.copyWith(color: color));
    }
  }

  Future<void> changeLocale(Locale locale) async {
    final result = await _localStorageRepo.changeLocale(locale);
    if (result.isSuccess) {
      emit(state.copyWith(locale: locale));
    }
  }
}
