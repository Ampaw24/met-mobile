import 'package:dio/dio.dart';

class ListingApiService {
  ListingApiService(this._dio);
  final Dio _dio;

  Future<List<Map<String, dynamic>>> getListings({
    String? categoryId,
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _dio.get('/listings', queryParameters: {
      if (categoryId != null && categoryId != 'all') 'category': categoryId,
      'page': page,
      'limit': limit,
    });
    return List<Map<String, dynamic>>.from(response.data['data'] as List);
  }

  Future<Map<String, dynamic>> getListing(String id) async {
    final response = await _dio.get('/listings/$id');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> createListing(
      Map<String, dynamic> data) async {
    final response = await _dio.post('/listings', data: data);
    return response.data as Map<String, dynamic>;
  }

  Future<void> deleteListing(String id) async {
    await _dio.delete('/listings/$id');
  }

  Future<List<Map<String, dynamic>>> getMyListings() async {
    final response = await _dio.get('/listings/me');
    return List<Map<String, dynamic>>.from(response.data['data'] as List);
  }

  Future<List<Map<String, dynamic>>> getSavedListings() async {
    final response = await _dio.get('/listings/saved');
    return List<Map<String, dynamic>>.from(response.data['data'] as List);
  }

  Future<void> toggleSaved(String listingId) async {
    await _dio.post('/listings/$listingId/save');
  }
}
