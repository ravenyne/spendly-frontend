import '../../domain/repositories/transaction_repository.dart';
import '../datasources/transaction_remote_data_source.dart';
import '../models/transaction_category_model.dart';
import '../models/transaction_model.dart';
import '../models/transaction_request_model.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionRemoteDataSource _remoteDataSource;

  TransactionRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<TransactionModel>> getTransactions({String? type}) async {
    return await _remoteDataSource.getTransactions(type: type);
  }

  @override
  Future<TransactionModel> createTransaction(
    TransactionRequestModel request,
  ) async {
    return await _remoteDataSource.createTransaction(request);
  }

  @override
  Future<TransactionModel> updateTransaction(
    int id,
    TransactionRequestModel request,
  ) async {
    return await _remoteDataSource.updateTransaction(id, request);
  }

  @override
  Future<void> deleteTransaction(int id) async {
    return await _remoteDataSource.deleteTransaction(id);
  }

  @override
  Future<List<TransactionCategoryModel>> getCategories() async {
    return await _remoteDataSource.getCategories();
  }
}
