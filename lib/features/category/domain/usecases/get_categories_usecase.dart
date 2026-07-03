import '../repositories/category_repository.dart';
import '../../data/models/category_model.dart';

class GetCategoriesUseCase {
  final CategoryRepository _repository;

  GetCategoriesUseCase(this._repository);

  Future<List<CategoryModel>> call() async {
    return await _repository.getCategories();
  }
}
