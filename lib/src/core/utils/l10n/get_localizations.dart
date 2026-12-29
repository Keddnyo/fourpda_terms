import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';

extension GetLocalizations on BuildContext {
  AppLocalizations get localizations => AppLocalizations.of(this)!;
}
