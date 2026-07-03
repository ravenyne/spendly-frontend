import 'recent_transaction_model.dart';

class DashboardModel {
  final double balance;
  final double income;
  final double expense;
  final List<RecentTransactionModel> recentTransactions;

  DashboardModel({
    required this.balance,
    required this.income,
    required this.expense,
    required this.recentTransactions,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      balance: (json['total_balance'] as num).toDouble(),
      income: (json['total_income'] as num).toDouble(),
      expense: (json['total_expense'] as num).toDouble(),
      recentTransactions: (json['recent_transactions'] as List<dynamic>)
          .map(
            (e) => RecentTransactionModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );
  }
}
