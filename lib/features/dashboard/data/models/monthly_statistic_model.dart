class MonthlyStatisticModel {
  final String month;
  final double income;
  final double expense;

  MonthlyStatisticModel({
    required this.month,
    required this.income,
    required this.expense,
  });

  factory MonthlyStatisticModel.fromJson(Map<String, dynamic> json) {
    return MonthlyStatisticModel(
      month: json['month'] as String,
      income: (json['income'] as num).toDouble(),
      expense: (json['expense'] as num).toDouble(),
    );
  }
}
