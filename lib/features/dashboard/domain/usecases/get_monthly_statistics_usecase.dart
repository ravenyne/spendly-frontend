import '../../data/models/monthly_statistic_model.dart';
import '../repositories/dashboard_repository.dart';

class GetMonthlyStatisticsUseCase {
  final DashboardRepository _repository;

  GetMonthlyStatisticsUseCase(this._repository);

  Future<List<MonthlyStatisticModel>> call() async {
    return await _repository.getMonthlyStatistics();
  }
}
