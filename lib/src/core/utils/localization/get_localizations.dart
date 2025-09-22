import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';

extension GetLocalizations on BuildContext {
  AppLocalizations get localizations => AppLocalizations.of(this)!;
}
