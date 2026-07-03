import '../../data/models/transaction_request_model.dart';

abstract class TransactionEvent {}

class LoadTransactions extends TransactionEvent {
  final String type;

  LoadTransactions({this.type = 'all'});
}

class RefreshTransactions extends TransactionEvent {}

class CreateTransaction extends TransactionEvent {
  final TransactionRequestModel request;

  CreateTransaction(this.request);
}

class UpdateTransaction extends TransactionEvent {
  final int id;
  final TransactionRequestModel request;

  UpdateTransaction({required this.id, required this.request});
}

class DeleteTransaction extends TransactionEvent {
  final int id;

  DeleteTransaction(this.id);
}
