import '../../data/models/wallet_model.dart';
import '../repositories/wallet_repository.dart';

class GetWalletsUseCase {
  final WalletRepository _repository;

  GetWalletsUseCase(this._repository);

  Future<List<WalletModel>> call() async {
    return await _repository.getWallets();
  }
}
