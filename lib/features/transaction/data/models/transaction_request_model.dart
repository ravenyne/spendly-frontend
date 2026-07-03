class TransactionRequestModel {
  final String title;
  final double amount;
  final String type;
  final String note;
  final String transactionDate;
  final int walletId;
  final int categoryId;

  TransactionRequestModel({
    required this.title,
    required this.amount,
    required this.type,
    required this.note,
    required this.transactionDate,
    required this.walletId,
    required this.categoryId,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'amount': amount,
      'type': type,
      'note': note,
      'transaction_date': transactionDate,
      'wallet_id': walletId,
      'category_id': categoryId,
    };
  }
}
