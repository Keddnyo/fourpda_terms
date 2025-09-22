import '../entity/term_category.dart';

abstract class TermRepository {
  Future<List<TermCategory>> get termCategories;
}
