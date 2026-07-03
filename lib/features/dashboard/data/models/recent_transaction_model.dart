class RecentTransactionModel {
  final String title;
  final String category;
  final String wallet;
  final DateTime date;
  final double amount;
  final String type;

  RecentTransactionModel({
    required this.title,
    required this.category,
    required this.wallet,
    required this.date,
    required this.amount,
    required this.type,
  });

  factory RecentTransactionModel.fromJson(Map<String, dynamic> json) {
    return RecentTransactionModel(
      title: json['title'] ?? '',
      category: json['category']?['name'] ?? '',
      wallet: json['wallet']?['name'] ?? '',
      date: DateTime.parse(json['transaction_date']),
      amount: double.tryParse(json['amount'].toString()) ?? 0,
      type: json['type'] ?? '',
    );
  }
}
