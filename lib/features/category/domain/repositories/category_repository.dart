import '../../data/models/category_model.dart';
import '../../data/models/category_request_model.dart';

abstract class CategoryRepository {
  Future<List<CategoryModel>> getCategories();
  Future<CategoryModel> createCategory(CategoryRequestModel request);
  Future<CategoryModel> updateCategory(int id, CategoryRequestModel request);
  Future<void> deleteCategory(int id);
}
