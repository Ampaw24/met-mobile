import 'package:dio/dio.dart';

class ChatApiService {
  ChatApiService(this._dio);
  final Dio _dio;

  Future<List<Map<String, dynamic>>> getConversations() async {
    final response = await _dio.get('/conversations');
    return List<Map<String, dynamic>>.from(response.data['data'] as List);
  }

  Future<List<Map<String, dynamic>>> getMessages(
    String conversationId, {
    int page = 1,
    int limit = 50,
  }) async {
    final response = await _dio.get(
      '/conversations/$conversationId/messages',
      queryParameters: {'page': page, 'limit': limit},
    );
    return List<Map<String, dynamic>>.from(response.data['data'] as List);
  }

  Future<Map<String, dynamic>> sendMessage({
    required String conversationId,
    required String text,
  }) async {
    final response = await _dio.post(
      '/conversations/$conversationId/messages',
      data: {'text': text},
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> startConversation({
    required String sellerId,
    required String listingId,
  }) async {
    final response = await _dio.post('/conversations', data: {
      'seller_id': sellerId,
      'listing_id': listingId,
    });
    return response.data as Map<String, dynamic>;
  }
}
