import '../../domain/repositories/category_repository.dart';
import '../datasources/category_remote_data_source.dart';
import '../models/category_model.dart';
import '../models/category_request_model.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryRemoteDataSource _remoteDataSource;

  CategoryRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<CategoryModel>> getCategories() async {
    return await _remoteDataSource.getCategories();
  }

  @override
  Future<CategoryModel> createCategory(CategoryRequestModel request) async {
    return await _remoteDataSource.createCategory(request);
  }

  @override
  Future<CategoryModel> updateCategory(
    int id,
    CategoryRequestModel request,
  ) async {
    return await _remoteDataSource.updateCategory(id, request);
  }

  @override
  Future<void> deleteCategory(int id) async {
    return await _remoteDataSource.deleteCategory(id);
  }
}
