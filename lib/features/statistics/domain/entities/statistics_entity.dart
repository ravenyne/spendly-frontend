import '../../../dashboard/data/models/dashboard_model.dart';
import '../../../dashboard/data/models/monthly_statistic_model.dart';
import '../../../transaction/data/models/transaction_model.dart';

class StatisticsEntity {
  final DashboardModel dashboard;
  final List<MonthlyStatisticModel> monthlyChart;
  final List<TransactionModel> transactions;

  StatisticsEntity({
    required this.dashboard,
    required this.monthlyChart,
    required this.transactions,
  });
}
