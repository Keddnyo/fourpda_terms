import 'package:material_ui/material_ui.dart';

extension Snackbar on BuildContext {
  void showSnackbar(String text) => ScaffoldMessenger.of(this)
    ..removeCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}
