import 'package:flutter/material.dart';

extension GetColorScheme on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
}
