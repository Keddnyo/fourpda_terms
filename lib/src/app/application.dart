import 'package:material_ui/material_ui.dart';

import '../core/utils/l10n/get_localizations.dart';
import '../features/terms/presentation/ui/screen/term_catalog_screen.dart';
import 'l10n/localization.dart';
import 'theme/theme.dart';

class Application extends StatelessWidget {
  const Application({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const TermCatalogScreen(),
      onGenerateTitle: (context) => context.localizations.appName,
      theme: Themes.theme,
      darkTheme: Themes.darkTheme,
      themeMode: Themes.themeMode,
      localizationsDelegates: Localization.localizationDelegates,
      supportedLocales: Localization.supportedLocales,
    );
  }
}
