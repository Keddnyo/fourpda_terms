import '../../../../core/constants.dart';
import '../../domain/entity/term_category.dart';
import '../../domain/repository/term_repository.dart';
import '../source/term_service.dart';

class TermRepositoryImpl implements TermRepository {
  final TermService _service;

  const TermRepositoryImpl({required TermService service}) : _service = service;

  @override
  Future<List<TermCategory>> get termCategories async {
    // List to hold term categories
    final termCategories = <TermCategory>[];

    // Regex to identify term titles
    final termTitleRegex = RegExp(Constants.termTitleRegexPattern);

    // Fetch terms from the service
    final terms = await _service.terms;

    // Variable to hold the current term category being processed
    TermCategory? pendingTermCategory;

    // Iterate through each term
    for (final term in terms) {
      // Check if the term matches the title regex
      final isTitle = termTitleRegex.hasMatch(term);

      if (isTitle) {
        // If there is a pending term category, add it to the list
        if (pendingTermCategory != null) {
          termCategories.add(pendingTermCategory);
        }

        // Extract the title from the term using regex
        final title = termTitleRegex.firstMatch(term)?.group(1) ?? term;

        // Create a new category with the extracted title
        pendingTermCategory = TermCategory(title: title, terms: []);
      } else {
        // If the term is not a title, add it to the current pending term category
        if (pendingTermCategory != null) {
          pendingTermCategory.terms.add(term);
        }
      }
    }

    // If there is a pending term category after the loop, add it to the list
    if (pendingTermCategory != null) {
      termCategories.add(pendingTermCategory);
    }

    // Return the list of term categories
    return termCategories;
  }
}
