import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lamma/features/settings/domain/repositories/theme_repository.dart';
import 'package:lamma/features/settings/presentation/viewmodel/theme_state.dart';
import 'package:material_ui/material_ui.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit(this._repository, ThemeMode initialMode)
    : super(ThemeState(themeMode: initialMode));

  final ThemeRepository _repository;

  Future<void> changeTheme(ThemeMode mode) async {
    if (state.themeMode == mode) return;

    await _repository.setThemeMode(mode);
    emit(state.copyWith(themeMode: mode));
  }
}
