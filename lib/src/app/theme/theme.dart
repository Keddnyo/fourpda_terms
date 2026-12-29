import 'package:material_ui/material_ui.dart';

class Theme {
  static final ThemeData lightTheme = ThemeData();

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.black,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.black,
      scrolledUnderElevation: 0.0,
    ),
  );

  static const ThemeMode themeMode = ThemeMode.system;
}
