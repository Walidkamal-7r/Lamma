import 'package:material_ui/material_ui.dart';

abstract interface class ThemeRepository {
  ThemeMode getThemeMode();

  Future<void> setThemeMode(ThemeMode mode);
}
