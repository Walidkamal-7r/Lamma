import 'package:lamma/features/settings/data/datasources/language_local_datasource.dart';
import 'package:lamma/features/settings/domain/repositories/language_repository.dart';

class LanguageRepositoryImpl implements LanguageRepository {
  LanguageRepositoryImpl(this._dataSource);

  final LanguageLocalDataSource _dataSource;

  @override
  String getLanguageCode() => _dataSource.getLanguageCode();

  @override
  Future<void> setLanguageCode(String code) =>
      _dataSource.saveLanguageCode(code);
}
