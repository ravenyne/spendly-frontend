import '../../../../core/network/dio_client.dart';
import '../../../dashboard/data/models/dashboard_model.dart';
import '../../../dashboard/data/models/monthly_statistic_model.dart';
import '../../../transaction/data/models/transaction_model.dart';

class StatisticsRemoteDataSource {
  final DioClient _dioClient;

  StatisticsRemoteDataSource(this._dioClient);

  Future<DashboardModel> getDashboardTotals() async {
    final response = await _dioClient.dio.get('/dashboard');
    return DashboardModel.fromJson(response.data['data']);
  }

  Future<List<MonthlyStatisticModel>> getMonthlyChart() async {
    final response = await _dioClient.dio.get('/statistics/monthly');
    final List<dynamic> data = response.data['data'];
    return data.map((e) => MonthlyStatisticModel.fromJson(e)).toList();
  }

  Future<List<TransactionModel>> getTransactions() async {
    final response = await _dioClient.dio.get('/transactions');
    final List<dynamic> data = response.data['data'];
    return data.map((e) => TransactionModel.fromJson(e)).toList();
  }
}
