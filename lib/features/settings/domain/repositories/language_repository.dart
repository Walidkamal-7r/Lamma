abstract interface class LanguageRepository {
  String getLanguageCode();

  Future<void> setLanguageCode(String code);
}
