import '../repositories/wallet_repository.dart';

class DeleteWalletUseCase {
  final WalletRepository _repository;

  DeleteWalletUseCase(this._repository);

  Future<void> call(int id) async {
    return await _repository.deleteWallet(id);
  }
}
