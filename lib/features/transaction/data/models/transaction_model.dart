import '../../../wallet/data/models/wallet_model.dart';
import 'transaction_category_model.dart';

class TransactionModel {
  final int id;
  final String title;
  final double amount;
  final String type;
  final String note;
  final DateTime transactionDate;
  final WalletModel? wallet;
  final TransactionCategoryModel? category;

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.note,
    required this.transactionDate,
    this.wallet,
    this.category,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? '',
      amount: double.tryParse(json['amount'].toString()) ?? 0.0,
      type: json['type'] ?? 'expense',
      note: json['note'] ?? '',
      transactionDate: json['transaction_date'] != null
          ? DateTime.parse(json['transaction_date'])
          : DateTime.now(),
      wallet: json['wallet'] != null
          ? WalletModel.fromJson(json['wallet'])
          : null,
      category: json['category'] != null
          ? TransactionCategoryModel.fromJson(json['category'])
          : null,
    );
  }
}
