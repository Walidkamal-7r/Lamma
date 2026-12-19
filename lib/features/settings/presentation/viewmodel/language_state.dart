import 'dart:ui';

class LanguageState {
  const LanguageState({required this.locale});

  final Locale locale;

  LanguageState copyWith({Locale? locale}) {
    return LanguageState(locale: locale ?? this.locale);
  }
}
