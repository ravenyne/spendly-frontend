import '../../../../core/network/dio_client.dart';
import '../models/wallet_model.dart';
import '../models/wallet_request_model.dart';

class WalletRemoteDataSource {
  final DioClient _dioClient;

  WalletRemoteDataSource(this._dioClient);

  Future<List<WalletModel>> getWallets() async {
    final response = await _dioClient.dio.get('/wallets');

    final List<dynamic> data = response.data['data'];

    return data.map((e) => WalletModel.fromJson(e)).toList();
  }

  Future<WalletModel> createWallet(WalletRequestModel request) async {
    final response = await _dioClient.dio.post(
      '/wallets',
      data: request.toJson(),
    );
    return WalletModel.fromJson(response.data['data']);
  }

  Future<WalletModel> updateWallet(int id, WalletRequestModel request) async {
    final response = await _dioClient.dio.put(
      '/wallets/$id',
      data: request.toJson(),
    );
    return WalletModel.fromJson(response.data['data']);
  }

  Future<void> deleteWallet(int id) async {
    await _dioClient.dio.delete('/wallets/$id');
  }
}
