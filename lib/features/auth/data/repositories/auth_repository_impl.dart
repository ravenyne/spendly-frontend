import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/auth_response_model.dart';
import '../models/login_request_model.dart';
import '../models/register_request_model.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<AuthResponseModel> login(LoginRequestModel request) async {
    return await _remoteDataSource.login(request);
  }

  @override
  Future<AuthResponseModel> register(RegisterRequestModel request) async {
    return await _remoteDataSource.register(request);
  }

  @override
  Future<void> logout() async {
    return await _remoteDataSource.logout();
  }

  @override
  Future<AuthResponseModel> refresh() async {
    return await _remoteDataSource.refresh();
  }

  @override
  Future<UserModel> me() async {
    return await _remoteDataSource.me();
  }
}
