import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations;
import 'package:hive_flutter/hive_flutter.dart';
import 'package:lamma/core/localization/app_localizations.dart';
import 'package:lamma/core/routing/app_router.dart';
import 'package:lamma/core/theme/app_theme.dart';
import 'package:lamma/features/settings/data/datasources/language_local_datasource.dart';
import 'package:lamma/features/settings/data/repositories/language_repository_impl.dart';
import 'package:lamma/features/settings/presentation/viewmodel/language_cubit.dart';
import 'package:lamma/features/settings/presentation/viewmodel/language_state.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  final settingsBox = await Hive.openBox<String>('settings_box');
  final savedLang = settingsBox.get('language_code') ?? 'ar';

  runApp(
    MyApp(
      initialLanguageCode: savedLang,
      settingsBox: settingsBox,
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.initialLanguageCode,
    required this.settingsBox,
  });

  final String initialLanguageCode;
  final Box<String> settingsBox;

  @override
  Widget build(BuildContext context) {
    final languageRepository = LanguageRepositoryImpl(
      LanguageLocalDataSource(settingsBox),
    );

    return BlocProvider(
      create: (_) => LanguageCubit(languageRepository, initialLanguageCode),
      child: BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, state) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            routerConfig: AppRouter.router,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.system,
            locale: state.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
          );
        },
      ),
    );
  }
}