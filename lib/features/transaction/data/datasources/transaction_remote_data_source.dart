import '../../../../core/network/dio_client.dart';
import '../models/transaction_category_model.dart';
import '../models/transaction_model.dart';
import '../models/transaction_request_model.dart';

class TransactionRemoteDataSource {
  final DioClient _dioClient;

  TransactionRemoteDataSource(this._dioClient);

  Future<List<TransactionModel>> getTransactions({String? type}) async {
    final response = await _dioClient.dio.get(
      '/transactions',
      queryParameters: type != null && type.toLowerCase() != 'all'
          ? {'type': type.toLowerCase()}
          : null,
    );
    final List<dynamic> data = response.data['data'];
    return data.map((e) => TransactionModel.fromJson(e)).toList();
  }

  Future<TransactionModel> createTransaction(
    TransactionRequestModel request,
  ) async {
    final response = await _dioClient.dio.post(
      '/transactions',
      data: request.toJson(),
    );
    return TransactionModel.fromJson(response.data['data']);
  }

  Future<TransactionModel> updateTransaction(
    int id,
    TransactionRequestModel request,
  ) async {
    final response = await _dioClient.dio.put(
      '/transactions/$id',
      data: request.toJson(),
    );
    return TransactionModel.fromJson(response.data['data']);
  }

  Future<void> deleteTransaction(int id) async {
    await _dioClient.dio.delete('/transactions/$id');
  }

  Future<List<TransactionCategoryModel>> getCategories() async {
    final response = await _dioClient.dio.get('/categories');
    final List<dynamic> data = response.data['data'];
    return data.map((e) => TransactionCategoryModel.fromJson(e)).toList();
  }
}
