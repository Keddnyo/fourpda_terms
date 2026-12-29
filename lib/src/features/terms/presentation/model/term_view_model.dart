import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants.dart';

class TermViewModel extends ChangeNotifier {
  /// Set to hold selected terms
  final _selectedTerms = <String>{};

  /// Returns the count of selected terms.
  int get selectedTermsCount => _selectedTerms.length;

  /// Checks if a specific term is selected.
  bool isTermSelected(String term) => _selectedTerms.contains(term);

  /// Indicates whether there are any selected terms.
  bool get hasSelectedTerms => _selectedTerms.isNotEmpty;

  /// Toggles the selection state of a term.
  void toggleTermSelection(String term) {
    if (isTermSelected(term)) {
      // If the term is already selected, remove it from the set
      _selectedTerms.remove(term);
    } else {
      // If the term is not selected, add it to the set
      _selectedTerms.add(term);
    }

    // Notify listeners about the change in selection
    notifyListeners();
  }

  /// Clears all selected terms.
  void clear() {
    // Clear the set of selected terms
    _selectedTerms.clear();

    // Notify listeners about the change
    notifyListeners();
  }

  /// Copies the selected terms to the clipboard with a prefix.
  void copySelectedTerms({void Function()? onCopied}) {
    // Join selected terms into a single string
    final text = _selectedTerms.join('\n');

    // Prepend the prefix to the text
    final content = '${Constants.termsPrefix}\n$text';

    // Copy the content to the clipboard
    Clipboard.setData(ClipboardData(text: content));

    // Call the onCopied callback if provided
    if (onCopied != null) {
      onCopied();
    }
  }
}
