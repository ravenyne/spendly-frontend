import '../../../../core/network/dio_client.dart';
import '../models/category_model.dart';
import '../models/category_request_model.dart';

class CategoryRemoteDataSource {
  final DioClient _dioClient;

  CategoryRemoteDataSource(this._dioClient);

  Future<List<CategoryModel>> getCategories() async {
    final response = await _dioClient.dio.get('/categories');
    final List<dynamic> data = response.data['data'];
    return data.map((e) => CategoryModel.fromJson(e)).toList();
  }

  Future<CategoryModel> createCategory(CategoryRequestModel request) async {
    final response = await _dioClient.dio.post(
      '/categories',
      data: request.toJson(),
    );
    return CategoryModel.fromJson(response.data['data']);
  }

  Future<CategoryModel> updateCategory(
    int id,
    CategoryRequestModel request,
  ) async {
    final response = await _dioClient.dio.put(
      '/categories/$id',
      data: request.toJson(),
    );
    return CategoryModel.fromJson(response.data['data']);
  }

  Future<void> deleteCategory(int id) async {
    await _dioClient.dio.delete('/categories/$id');
  }
}
