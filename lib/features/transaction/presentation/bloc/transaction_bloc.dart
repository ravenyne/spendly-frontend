import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_transactions_usecase.dart';
import '../../domain/usecases/create_transaction_usecase.dart';
import '../../domain/usecases/update_transaction_usecase.dart';
import '../../domain/usecases/delete_transaction_usecase.dart';
import '../../domain/usecases/get_transaction_categories_usecase.dart';
import '../../data/models/transaction_category_model.dart';

import 'transaction_event.dart';
import 'transaction_state.dart';

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  final GetTransactionsUseCase _getTransactionsUseCase;
  final CreateTransactionUseCase _createTransactionUseCase;
  final UpdateTransactionUseCase _updateTransactionUseCase;
  final DeleteTransactionUseCase _deleteTransactionUseCase;
  final GetTransactionCategoriesUseCase _getCategoriesUseCase;

  String _currentFilter = 'all';
  List<TransactionCategoryModel> _cachedCategories = [];

  TransactionBloc({
    required GetTransactionsUseCase getTransactionsUseCase,
    required CreateTransactionUseCase createTransactionUseCase,
    required UpdateTransactionUseCase updateTransactionUseCase,
    required DeleteTransactionUseCase deleteTransactionUseCase,
    required GetTransactionCategoriesUseCase getCategoriesUseCase,
  }) : _getTransactionsUseCase = getTransactionsUseCase,
       _createTransactionUseCase = createTransactionUseCase,
       _updateTransactionUseCase = updateTransactionUseCase,
       _deleteTransactionUseCase = deleteTransactionUseCase,
       _getCategoriesUseCase = getCategoriesUseCase,
       super(TransactionInitial()) {
    on<LoadTransactions>(_onLoadTransactions);
    on<RefreshTransactions>(_onRefreshTransactions);
    on<CreateTransaction>(_onCreateTransaction);
    on<UpdateTransaction>(_onUpdateTransaction);
    on<DeleteTransaction>(_onDeleteTransaction);
  }

  Future<void> _onLoadTransactions(
    LoadTransactions event,
    Emitter<TransactionState> emit,
  ) async {
    _currentFilter = event.type;
    emit(TransactionLoading());
    await _fetchData(emit);
  }

  Future<void> _onRefreshTransactions(
    RefreshTransactions event,
    Emitter<TransactionState> emit,
  ) async {
    await _fetchData(emit);
  }

  Future<void> _onCreateTransaction(
    CreateTransaction event,
    Emitter<TransactionState> emit,
  ) async {
    try {
      await _createTransactionUseCase(event.request);
      await _fetchData(emit);
    } catch (e) {
      emit(TransactionError(_mapErrorToMessage(e)));
    }
  }

  Future<void> _onUpdateTransaction(
    UpdateTransaction event,
    Emitter<TransactionState> emit,
  ) async {
    try {
      await _updateTransactionUseCase(event.id, event.request);
      await _fetchData(emit);
    } catch (e) {
      emit(TransactionError(_mapErrorToMessage(e)));
    }
  }

  Future<void> _onDeleteTransaction(
    DeleteTransaction event,
    Emitter<TransactionState> emit,
  ) async {
    try {
      await _deleteTransactionUseCase(event.id);
      await _fetchData(emit);
    } catch (e) {
      emit(TransactionError(_mapErrorToMessage(e)));
    }
  }

  Future<void> _fetchData(Emitter<TransactionState> emit) async {
    try {
      if (_cachedCategories.isEmpty) {
        _cachedCategories = await _getCategoriesUseCase();
      }

      final transactions = await _getTransactionsUseCase(type: _currentFilter);

      emit(
        TransactionLoaded(
          transactions: transactions,
          categories: _cachedCategories,
          currentFilter: _currentFilter,
        ),
      );
    } catch (e) {
      emit(TransactionError(_mapErrorToMessage(e)));
    }
  }

  String _mapErrorToMessage(dynamic error) {
    if (error is DioException) {
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout) {
        return 'Connection timed out. Please try again.';
      }
      if (error.error is SocketException) {
        return 'No internet connection. Please check your network.';
      }

      final response = error.response;
      if (response != null) {
        switch (response.statusCode) {
          case 401:
            return 'Unauthorized. Please login again.';
          case 422:
            final data = response.data;
            if (data is Map && data.containsKey('message')) {
              return data['message'].toString();
            } else if (data is Map && data.containsKey('errors')) {
              final errors = data['errors'] as Map<String, dynamic>;
              if (errors.isNotEmpty) {
                return errors.values.first[0].toString();
              }
            }
            return 'Validation failed. Please check your input.';
          case 500:
            return 'Server error. Please try again later.';
          default:
            return 'An unexpected error occurred (${response.statusCode}).';
        }
      }
    }
    return 'An unexpected error occurred.';
  }
}
