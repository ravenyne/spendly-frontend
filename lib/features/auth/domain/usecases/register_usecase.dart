import '../../data/models/auth_response_model.dart';
import '../../data/models/register_request_model.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository _repository;

  RegisterUseCase(this._repository);

  Future<AuthResponseModel> call(RegisterRequestModel request) async {
    return await _repository.register(request);
  }
}
