import '../../data/models/wallet_model.dart';
import '../../data/models/wallet_request_model.dart';
import '../repositories/wallet_repository.dart';

class CreateWalletUseCase {
  final WalletRepository _repository;

  CreateWalletUseCase(this._repository);

  Future<WalletModel> call(WalletRequestModel request) async {
    return await _repository.createWallet(request);
  }
}
