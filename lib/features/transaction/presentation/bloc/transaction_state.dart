import '../../data/models/transaction_model.dart';
import '../../data/models/transaction_category_model.dart';

abstract class TransactionState {}

class TransactionInitial extends TransactionState {}

class TransactionLoading extends TransactionState {}

class TransactionLoaded extends TransactionState {
  final List<TransactionModel> transactions;
  final List<TransactionCategoryModel> categories;
  final String currentFilter;

  TransactionLoaded({
    required this.transactions,
    required this.categories,
    required this.currentFilter,
  });
}

class TransactionError extends TransactionState {
  final String message;

  TransactionError(this.message);
}
