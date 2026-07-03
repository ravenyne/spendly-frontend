import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import '../services/secure_storage_service.dart';

class DioClient {
  final Dio _dio;
  final SecureStorageService _secureStorageService;

  DioClient(this._dio, this._secureStorageService) {
    _dio.options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      receiveTimeout: const Duration(milliseconds: ApiConstants.receiveTimeout),
      connectTimeout: const Duration(
        milliseconds: ApiConstants.connectionTimeout,
      ),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _secureStorageService.getToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          return handler.next(e);
        },
      ),
    );
  }

  Dio get dio => _dio;
}
