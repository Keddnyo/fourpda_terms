import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';

class Localization {
  static List<LocalizationsDelegate> get localizationDelegates => [
    AppLocalizations.delegate,
  ];

  static List<Locale> get supportedLocales => [Locale('en'), Locale('ru')];
}
