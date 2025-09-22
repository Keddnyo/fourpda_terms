import '../../data/repository/term_repository_impl.dart';
import '../../data/source/term_service.dart';
import '../../domain/use_cases/get_term_categories.dart';

class TermProvider {
  /// Fetching term data
  static final _service = TermService();

  /// Repository that interacts with the service to provide data handling logic
  static final _repository = TermRepositoryImpl(service: _service);

  /// Use case that retrieves term categories using the repository
  static final _useCase = GetTermCategories(repository: _repository);

  /// Executes the use case to fetch terms and expose them as a static variable
  static final terms = _useCase();
}
