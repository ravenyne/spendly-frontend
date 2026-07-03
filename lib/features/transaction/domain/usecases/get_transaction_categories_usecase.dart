import '../repositories/transaction_repository.dart';
import '../../data/models/transaction_category_model.dart';

class GetTransactionCategoriesUseCase {
  final TransactionRepository _repository;

  GetTransactionCategoriesUseCase(this._repository);

  Future<List<TransactionCategoryModel>> call() async {
    return await _repository.getCategories();
  }
}
