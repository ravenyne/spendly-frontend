import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/secure_storage_service.dart';
import '../../data/models/login_request_model.dart';
import '../../data/models/register_request_model.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final LogoutUseCase _logoutUseCase;
  final GetCurrentUserUseCase _getCurrentUserUseCase;
  final SecureStorageService _secureStorageService;

  AuthBloc({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required LogoutUseCase logoutUseCase,
    required GetCurrentUserUseCase getCurrentUserUseCase,
    required SecureStorageService secureStorageService,
  }) : _loginUseCase = loginUseCase,
       _registerUseCase = registerUseCase,
       _logoutUseCase = logoutUseCase,
       _getCurrentUserUseCase = getCurrentUserUseCase,
       _secureStorageService = secureStorageService,
       super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<RegisterRequested>(_onRegisterRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<CheckAuthentication>(_onCheckAuthentication);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final response = await _loginUseCase(
        LoginRequestModel(email: event.email, password: event.password),
      );
      await _secureStorageService.saveToken(response.token);
      emit(AuthAuthenticated(response.user));
    } catch (e) {
      emit(AuthError(_mapErrorToMessage(e)));
    }
  }

  Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final response = await _registerUseCase(
        RegisterRequestModel(
          name: event.name,
          email: event.email,
          password: event.password,
          passwordConfirmation: event.passwordConfirmation,
        ),
      );
      await _secureStorageService.saveToken(response.token);
      emit(AuthAuthenticated(response.user));
    } catch (e) {
      emit(AuthError(_mapErrorToMessage(e)));
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await _logoutUseCase();
    } catch (_) {
      // Ignore errors on logout (e.g. if token is already expired)
    } finally {
      await _secureStorageService.deleteToken();
      emit(AuthUnauthenticated());
    }
  }

  Future<void> _onCheckAuthentication(
    CheckAuthentication event,
    Emitter<AuthState> emit,
  ) async {
    final token = await _secureStorageService.getToken();
    if (token == null) {
      emit(AuthUnauthenticated());
      return;
    }

    try {
      final user = await _getCurrentUserUseCase();
      emit(AuthAuthenticated(user));
    } catch (e) {
      // If /me fails, clear token and unauthenticate
      await _secureStorageService.deleteToken();
      emit(AuthUnauthenticated());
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
            return 'Invalid credentials or unauthorized access.';
          case 422:
            // Extract the first validation message if possible, or return a generic one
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
            return 'An unexpected error occurred (\${response.statusCode}).';
        }
      }
    }
    return 'An unexpected error occurred.';
  }
}
