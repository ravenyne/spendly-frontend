import '../../data/models/wallet_model.dart';
import '../../data/models/wallet_request_model.dart';
import '../repositories/wallet_repository.dart';

class UpdateWalletUseCase {
  final WalletRepository _repository;

  UpdateWalletUseCase(this._repository);

  Future<WalletModel> call(int id, WalletRequestModel request) async {
    return await _repository.updateWallet(id, request);
  }
}
