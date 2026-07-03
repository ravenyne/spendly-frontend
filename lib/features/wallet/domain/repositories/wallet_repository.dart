import '../../data/models/wallet_model.dart';
import '../../data/models/wallet_request_model.dart';

abstract class WalletRepository {
  Future<List<WalletModel>> getWallets();
  Future<WalletModel> createWallet(WalletRequestModel request);
  Future<WalletModel> updateWallet(int id, WalletRequestModel request);
  Future<void> deleteWallet(int id);
}
