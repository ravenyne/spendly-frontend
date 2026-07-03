import '../../../../core/network/dio_client.dart';
import '../models/dashboard_model.dart';
import '../models/monthly_statistic_model.dart';

class DashboardRemoteDataSource {
  final DioClient _dioClient;

  DashboardRemoteDataSource(this._dioClient);

  Future<DashboardModel> getDashboard() async {
    final response = await _dioClient.dio.get('/dashboard');

    return DashboardModel.fromJson(response.data['data']);
  }

  Future<List<MonthlyStatisticModel>> getMonthlyStatistics() async {
    final response = await _dioClient.dio.get('/statistics/monthly');

    final List<dynamic> data = response.data['data'];

    return data.map((e) => MonthlyStatisticModel.fromJson(e)).toList();
  }
}
