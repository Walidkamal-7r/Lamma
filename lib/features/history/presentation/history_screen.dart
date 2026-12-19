import 'package:lamma/core/localization/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.historyTitle)),
      body: Center(child: Text(l10n.historyTitle)),
    );
  }
}
