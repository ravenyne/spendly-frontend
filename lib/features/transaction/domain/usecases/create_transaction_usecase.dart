import '../repositories/transaction_repository.dart';
import '../../data/models/transaction_model.dart';
import '../../data/models/transaction_request_model.dart';

class CreateTransactionUseCase {
  final TransactionRepository _repository;

  CreateTransactionUseCase(this._repository);

  Future<TransactionModel> call(TransactionRequestModel request) async {
    return await _repository.createTransaction(request);
  }
}
