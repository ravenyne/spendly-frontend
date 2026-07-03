import '../repositories/transaction_repository.dart';
import '../../data/models/transaction_model.dart';

class GetTransactionsUseCase {
  final TransactionRepository _repository;

  GetTransactionsUseCase(this._repository);

  Future<List<TransactionModel>> call({String? type}) async {
    return await _repository.getTransactions(type: type);
  }
}
