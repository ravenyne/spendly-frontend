import '../../../../../core/network/dio_client.dart';
import '../models/auth_response_model.dart';
import '../models/login_request_model.dart';
import '../models/register_request_model.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  final DioClient _dioClient;

  AuthRemoteDataSource(this._dioClient);

  Future<AuthResponseModel> login(LoginRequestModel request) async {
    final response = await _dioClient.dio.post(
      '/login',
      data: request.toJson(),
    );
    return AuthResponseModel.fromJson(response.data);
  }

  Future<AuthResponseModel> register(RegisterRequestModel request) async {
    final response = await _dioClient.dio.post(
      '/register',
      data: request.toJson(),
    );
    return AuthResponseModel.fromJson(response.data);
  }

  Future<void> logout() async {
    await _dioClient.dio.post('/logout');
  }

  Future<AuthResponseModel> refresh() async {
    final response = await _dioClient.dio.post('/refresh');
    return AuthResponseModel.fromJson(response.data);
  }

  Future<UserModel> me() async {
    final response = await _dioClient.dio.get('/me');

    return UserModel.fromJson(response.data['data']['user']);
  }
}
