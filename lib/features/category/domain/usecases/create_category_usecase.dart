import '../repositories/category_repository.dart';
import '../../data/models/category_model.dart';
import '../../data/models/category_request_model.dart';

class CreateCategoryUseCase {
  final CategoryRepository _repository;

  CreateCategoryUseCase(this._repository);

  Future<CategoryModel> call(CategoryRequestModel request) async {
    return await _repository.createCategory(request);
  }
}
