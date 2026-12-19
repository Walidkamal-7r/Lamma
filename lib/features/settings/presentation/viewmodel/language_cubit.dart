import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lamma/features/settings/domain/repositories/language_repository.dart';
import 'package:lamma/features/settings/presentation/viewmodel/language_state.dart';

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit(this._repository, String initialCode)
    : super(LanguageState(locale: Locale(initialCode)));

  final LanguageRepository _repository;

  Future<void> changeLanguage(String languageCode) async {
    if (state.locale.languageCode == languageCode) return;

    await _repository.setLanguageCode(languageCode);
    emit(state.copyWith(locale: Locale(languageCode)));
  }
}
