import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/dashboard_remote_data_source.dart';
import '../models/dashboard_model.dart';
import '../models/monthly_statistic_model.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardRemoteDataSource _remoteDataSource;

  DashboardRepositoryImpl(this._remoteDataSource);

  @override
  Future<DashboardModel> getDashboard() async {
    return await _remoteDataSource.getDashboard();
  }

  @override
  Future<List<MonthlyStatisticModel>> getMonthlyStatistics() async {
    return await _remoteDataSource.getMonthlyStatistics();
  }
}
