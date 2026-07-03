import '../repositories/category_repository.dart';
import '../../data/models/category_model.dart';
import '../../data/models/category_request_model.dart';

class UpdateCategoryUseCase {
  final CategoryRepository _repository;

  UpdateCategoryUseCase(this._repository);

  Future<CategoryModel> call(int id, CategoryRequestModel request) async {
    return await _repository.updateCategory(id, request);
  }
}
