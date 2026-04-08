import 'package:dio/dio.dart';

class AuthApiService {
  AuthApiService(this._dio);
  final Dio _dio;

  Future<Map<String, dynamic>> login({
    required String emailOrPhone,
    required String password,
  }) async {
    final response = await _dio.post('/auth/login', data: {
      'email_or_phone': emailOrPhone,
      'password': password,
    });
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> signUp({
    required String emailOrPhone,
    required String password,
  }) async {
    final response = await _dio.post('/auth/register', data: {
      'email_or_phone': emailOrPhone,
      'password': password,
    });
    return response.data as Map<String, dynamic>;
  }

  Future<void> forgotPassword(String emailOrPhone) async {
    await _dio.post('/auth/forgot-password', data: {
      'email_or_phone': emailOrPhone,
    });
  }

  Future<void> logout() async {
    await _dio.post('/auth/logout');
  }
}
