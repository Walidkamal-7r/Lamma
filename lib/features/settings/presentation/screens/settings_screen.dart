import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lamma/core/localization/app_localizations.dart';
import 'package:lamma/features/settings/presentation/viewmodel/language_cubit.dart';
import 'package:lamma/features/settings/presentation/viewmodel/language_state.dart';
import 'package:material_ui/material_ui.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsTitle),
      ),
      body: BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, state) {
          final currentCode = state.locale.languageCode;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                l10n.language,
                style: Theme
                    .of(context)
                    .textTheme
                    .titleMedium,
              ),
              const SizedBox(height: 8),
              Card(
                child: RadioGroup<String>(
                  groupValue: currentCode,
                  onChanged: (value) {
                    if (value != null) {
                      context.read<LanguageCubit>().changeLanguage(value);
                    }
                  },
                  child: const Column(
                    children: [
                      RadioListTile<String>(
                        title: Text('العربية'),
                        subtitle: Text('Arabic'),
                        value: 'ar',
                      ),
                      Divider(height: 1),
                      RadioListTile<String>(
                        title: Text('English'),
                        subtitle: Text('الإنجليزية'),
                        value: 'en',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}