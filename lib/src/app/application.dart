import 'package:material_ui/material_ui.dart' hide Theme;

import '../core/utils/localization/get_localizations.dart';
import '../features/terms/presentation/ui/screen/term_catalog_screen.dart';
import 'localization/localization.dart';
import 'theme/theme.dart';

class Application extends StatelessWidget {
  const Application({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    home: const TermCatalogScreen(),
    onGenerateTitle: (context) => context.localizations.appName,
    theme: Theme.lightTheme,
    darkTheme: Theme.darkTheme,
    themeMode: Theme.themeMode,
    localizationsDelegates: Localization.localizationDelegates,
    supportedLocales: Localization.supportedLocales,
  );
}
