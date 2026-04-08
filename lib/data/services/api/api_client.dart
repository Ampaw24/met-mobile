import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../services/local/auth_local_service.dart';

class ApiClient {
  ApiClient(this._authLocalService) {
    _dio = Dio(BaseOptions(
      baseUrl: 'https://api.vibemarket.app/v1',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    ));

    _dio.interceptors.addAll([
      _authInterceptor(),
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (obj) => debugPrint(obj.toString()),
      ),
    ]);
  }

  final AuthLocalService _authLocalService;
  late final Dio _dio;

  Dio get dio => _dio;

  InterceptorsWrapper _authInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _authLocalService.getToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          await _authLocalService.clearAll();
        }
        handler.next(error);
      },
    );
  }
}
