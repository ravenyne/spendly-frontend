import '../../data/models/transaction_category_model.dart';
import '../../data/models/transaction_model.dart';
import '../../data/models/transaction_request_model.dart';

abstract class TransactionRepository {
  Future<List<TransactionModel>> getTransactions({String? type});
  Future<TransactionModel> createTransaction(TransactionRequestModel request);
  Future<TransactionModel> updateTransaction(
    int id,
    TransactionRequestModel request,
  );
  Future<void> deleteTransaction(int id);
  Future<List<TransactionCategoryModel>> getCategories();
}
