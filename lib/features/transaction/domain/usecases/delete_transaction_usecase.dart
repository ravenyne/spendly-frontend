import '../repositories/transaction_repository.dart';

class DeleteTransactionUseCase {
  final TransactionRepository _repository;

  DeleteTransactionUseCase(this._repository);

  Future<void> call(int id) async {
    return await _repository.deleteTransaction(id);
  }
}
