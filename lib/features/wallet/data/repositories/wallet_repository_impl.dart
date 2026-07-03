import '../../domain/repositories/wallet_repository.dart';
import '../datasources/wallet_remote_data_source.dart';
import '../models/wallet_model.dart';
import '../models/wallet_request_model.dart';

class WalletRepositoryImpl implements WalletRepository {
  final WalletRemoteDataSource _remoteDataSource;

  WalletRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<WalletModel>> getWallets() async {
    return await _remoteDataSource.getWallets();
  }

  @override
  Future<WalletModel> createWallet(WalletRequestModel request) async {
    return await _remoteDataSource.createWallet(request);
  }

  @override
  Future<WalletModel> updateWallet(int id, WalletRequestModel request) async {
    return await _remoteDataSource.updateWallet(id, request);
  }

  @override
  Future<void> deleteWallet(int id) async {
    return await _remoteDataSource.deleteWallet(id);
  }
}
