import '../../domain/entities/statistics_entity.dart';
import '../../domain/repositories/statistics_repository.dart';
import '../datasources/statistics_remote_data_source.dart';

class StatisticsRepositoryImpl implements StatisticsRepository {
  final StatisticsRemoteDataSource _remoteDataSource;

  StatisticsRepositoryImpl(this._remoteDataSource);

  @override
  Future<StatisticsEntity> getStatistics() async {
    final dashboard = await _remoteDataSource.getDashboardTotals();
    final monthlyChart = await _remoteDataSource.getMonthlyChart();
    final transactions = await _remoteDataSource.getTransactions();

    return StatisticsEntity(
      dashboard: dashboard,
      monthlyChart: monthlyChart,
      transactions: transactions,
    );
  }
}
