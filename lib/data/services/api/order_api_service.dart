import 'package:dio/dio.dart';

class OrderApiService {
  OrderApiService(this._dio);
  final Dio _dio;

  Future<Map<String, dynamic>> createOrder(
      Map<String, dynamic> data) async {
    final response = await _dio.post('/orders', data: data);
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getOrder(String id) async {
    final response = await _dio.get('/orders/$id');
    return response.data as Map<String, dynamic>;
  }

  Future<List<Map<String, dynamic>>> getOrders() async {
    final response = await _dio.get('/orders');
    return List<Map<String, dynamic>>.from(response.data['data'] as List);
  }
}
