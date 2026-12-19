import 'package:hive_flutter/hive_flutter.dart';

class ThemeLocalDataSource {
  ThemeLocalDataSource(this._box);

  final Box<String> _box;
  static const _key = 'theme_mode';

  String getThemeModeName() {
    return _box.get(_key) ?? 'system';
  }

  Future<void> saveThemeModeName(String modeName) async {
    await _box.put(_key, modeName);
  }
}
