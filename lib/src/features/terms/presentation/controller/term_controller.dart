import '../model/term_view_model.dart';

class TermController {
  final TermViewModel viewModel;

  const TermController({required this.viewModel});

  /// Indicates whether the current state allows popping the view.
  bool get canPop => !viewModel.hasSelectedTerms;

  /// Indicates whether the application is in selection mode.
  bool get isSelectionMode => viewModel.hasSelectedTerms;

  /// Returns the count of currently selected terms.
  int get termSelectedCount => viewModel.selectedTermsCount;

  /// Checks if a specific term is selected.
  bool isTermSelected(String term) => viewModel.isTermSelected(term);

  /// Clears the selected terms when the clear button is tapped.
  void onClearButtonTap() => viewModel.clear();

  /// Handles the copy button tap event,
  /// copying selected terms and clearing the selection.
  void onCopyButtonTap({required void Function() onCopied}) {
    viewModel.copySelectedTerms(onCopied: onCopied); // Copy selected terms
    viewModel.clear(); // Clear the selection after copying
  }

  /// Handles the tap event on a term.
  ///
  /// If in selection mode, toggles the term selection;
  /// otherwise, copies the term.
  void onTermTap(String term, {required void Function() onCopied}) {
    // Toggle selection if already in selection mode
    if (viewModel.hasSelectedTerms) {
      viewModel.toggleTermSelection(term);
      return;
    }

    // Select the term
    viewModel.toggleTermSelection(term);

    // Copy the term
    viewModel.copySelectedTerms(onCopied: onCopied);

    // Clear selection after copying
    viewModel.clear();
  }

  /// Handles the long press event on a term to toggle its selection.
  void onTermLongPress(String term) => viewModel.toggleTermSelection(term);
}
