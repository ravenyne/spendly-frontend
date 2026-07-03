import '../../data/models/dashboard_model.dart';
import '../../data/models/monthly_statistic_model.dart';

abstract class DashboardRepository {
  Future<DashboardModel> getDashboard();
  Future<List<MonthlyStatisticModel>> getMonthlyStatistics();
}
