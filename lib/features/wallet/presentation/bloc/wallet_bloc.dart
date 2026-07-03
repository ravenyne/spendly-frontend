import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_wallets_usecase.dart';
import '../../domain/usecases/create_wallet_usecase.dart';
import '../../domain/usecases/update_wallet_usecase.dart';
import '../../domain/usecases/delete_wallet_usecase.dart';
import 'wallet_event.dart';
import 'wallet_state.dart';

class WalletBloc extends Bloc<WalletEvent, WalletState> {
  final GetWalletsUseCase _getWalletsUseCase;
  final CreateWalletUseCase _createWalletUseCase;
  final UpdateWalletUseCase _updateWalletUseCase;
  final DeleteWalletUseCase _deleteWalletUseCase;

  WalletBloc({
    required GetWalletsUseCase getWalletsUseCase,
    required CreateWalletUseCase createWalletUseCase,
    required UpdateWalletUseCase updateWalletUseCase,
    required DeleteWalletUseCase deleteWalletUseCase,
  }) : _getWalletsUseCase = getWalletsUseCase,
       _createWalletUseCase = createWalletUseCase,
       _updateWalletUseCase = updateWalletUseCase,
       _deleteWalletUseCase = deleteWalletUseCase,
       super(WalletInitial()) {
    on<LoadWallets>(_onLoadWallets);
    on<RefreshWallets>(_onRefreshWallets);
    on<CreateWallet>(_onCreateWallet);
    on<UpdateWallet>(_onUpdateWallet);
    on<DeleteWallet>(_onDeleteWallet);
  }

  Future<void> _onLoadWallets(
    LoadWallets event,
    Emitter<WalletState> emit,
  ) async {
    emit(WalletLoading());
    await _fetchWallets(emit);
  }

  Future<void> _onRefreshWallets(
    RefreshWallets event,
    Emitter<WalletState> emit,
  ) async {
    await _fetchWallets(emit);
  }

  Future<void> _onCreateWallet(
    CreateWallet event,
    Emitter<WalletState> emit,
  ) async {
    try {
      await _createWalletUseCase(event.request);
      await _fetchWallets(emit);
    } catch (e) {
      emit(WalletError(_mapErrorToMessage(e)));
    }
  }

  Future<void> _onUpdateWallet(
    UpdateWallet event,
    Emitter<WalletState> emit,
  ) async {
    try {
      await _updateWalletUseCase(event.id, event.request);
      await _fetchWallets(emit);
    } catch (e) {
      emit(WalletError(_mapErrorToMessage(e)));
    }
  }

  Future<void> _onDeleteWallet(
    DeleteWallet event,
    Emitter<WalletState> emit,
  ) async {
    try {
      await _deleteWalletUseCase(event.id);
      await _fetchWallets(emit);
    } catch (e) {
      emit(WalletError(_mapErrorToMessage(e)));
    }
  }

  Future<void> _fetchWallets(Emitter<WalletState> emit) async {
    try {
      final wallets = await _getWalletsUseCase();
      emit(WalletLoaded(wallets));
    } catch (e) {
      emit(WalletError(_mapErrorToMessage(e)));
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
