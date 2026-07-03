import '../../data/models/auth_response_model.dart';
import '../repositories/auth_repository.dart';

class RefreshTokenUseCase {
  final AuthRepository _repository;

  RefreshTokenUseCase(this._repository);

  Future<AuthResponseModel> call() async {
    return await _repository.refresh();
  }
}
