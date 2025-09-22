import '../entity/term_category.dart';
import '../repository/term_repository.dart';

class GetTermCategories {
  final TermRepository _repository;

  const GetTermCategories({required TermRepository repository})
    : _repository = repository;

  Future<List<TermCategory>> call() => _repository.termCategories;
}
