import '../../data/models/auth_response_model.dart';
import '../../data/models/login_request_model.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  Future<AuthResponseModel> call(LoginRequestModel request) async {
    return await _repository.login(request);
  }
}
