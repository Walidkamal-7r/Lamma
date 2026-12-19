import 'package:hive_flutter/hive_flutter.dart';

class LanguageLocalDataSource {
  LanguageLocalDataSource(this._box);

  final Box<String> _box;
  static const _key = 'language_code';

  String getLanguageCode() {
    return _box.get(_key) ?? 'ar';
  }

  Future<void> saveLanguageCode(String code) async {
    await _box.put(_key, code);
  }
}
