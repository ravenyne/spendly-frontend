import '../repositories/transaction_repository.dart';
import '../../data/models/transaction_model.dart';
import '../../data/models/transaction_request_model.dart';

class UpdateTransactionUseCase {
  final TransactionRepository _repository;

  UpdateTransactionUseCase(this._repository);

  Future<TransactionModel> call(int id, TransactionRequestModel request) async {
    return await _repository.updateTransaction(id, request);
  }
}
