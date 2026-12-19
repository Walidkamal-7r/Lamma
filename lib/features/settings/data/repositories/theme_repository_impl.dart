import 'package:lamma/features/settings/data/datasources/theme_local_datasource.dart';
import 'package:lamma/features/settings/domain/repositories/theme_repository.dart';
import 'package:material_ui/material_ui.dart';

class ThemeRepositoryImpl implements ThemeRepository {
  ThemeRepositoryImpl(this._localDataSource);

  final ThemeLocalDataSource _localDataSource;

  @override
  ThemeMode getThemeMode() {
    final saved = _localDataSource.getThemeModeName();
    return switch (saved) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  @override
  Future<void> setThemeMode(ThemeMode mode) {
    return _localDataSource.saveThemeModeName(mode.name);
  }
}
