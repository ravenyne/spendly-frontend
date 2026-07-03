import '../../data/models/dashboard_model.dart';
import '../repositories/dashboard_repository.dart';

class GetDashboardUseCase {
  final DashboardRepository _repository;

  GetDashboardUseCase(this._repository);

  Future<DashboardModel> call() async {
    return await _repository.getDashboard();
  }
}
