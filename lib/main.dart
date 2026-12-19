import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations;
import 'package:hive_flutter/hive_flutter.dart';
import 'package:lamma/core/localization/app_localizations.dart';
import 'package:lamma/core/routing/app_router.dart';
import 'package:lamma/core/theme/app_theme.dart';
import 'package:lamma/features/settings/data/datasources/language_local_datasource.dart';
import 'package:lamma/features/settings/data/datasources/theme_local_datasource.dart';
import 'package:lamma/features/settings/data/repositories/language_repository_impl.dart';
import 'package:lamma/features/settings/data/repositories/theme_repository_impl.dart';
import 'package:lamma/features/settings/presentation/viewmodel/language_cubit.dart';
import 'package:lamma/features/settings/presentation/viewmodel/language_state.dart';
import 'package:lamma/features/settings/presentation/viewmodel/theme_cubit.dart';
import 'package:lamma/features/settings/presentation/viewmodel/theme_state.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  final settingsBox = await Hive.openBox<String>('settings_box');
  final savedLang = settingsBox.get('language_code') ?? 'ar';
  final savedTheme = _parseThemeMode(settingsBox.get('theme_mode'));

  runApp(
    MyApp(
      initialLanguageCode: savedLang,
      initialThemeMode: savedTheme,
      settingsBox: settingsBox,
    ),
  );
}

ThemeMode _parseThemeMode(String? value) {
  return switch (value) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.initialLanguageCode,
    required this.initialThemeMode,
    required this.settingsBox,
  });

  final String initialLanguageCode;
  final ThemeMode initialThemeMode;
  final Box<String> settingsBox;

  @override
  Widget build(BuildContext context) {
    final languageRepository = LanguageRepositoryImpl(
      LanguageLocalDataSource(settingsBox),
    );
    final themeRepository = ThemeRepositoryImpl(
      ThemeLocalDataSource(settingsBox),
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => LanguageCubit(languageRepository, initialLanguageCode),
        ),
        BlocProvider(
          create: (_) => ThemeCubit(themeRepository, initialThemeMode),
        ),
      ],
      child: BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, langState) {
          return BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, themeState) {
              return MaterialApp.router(
                debugShowCheckedModeBanner: false,
                routerConfig: AppRouter.router,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeState.themeMode,
                locale: langState.locale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                ],
              );
            },
          );
        },
      ),
    );
  }
}