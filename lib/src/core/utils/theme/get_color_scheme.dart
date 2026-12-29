import 'package:material_ui/material_ui.dart';

extension GetColorScheme on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
}
