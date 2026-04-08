import '../../domain/repositories/i_listing_repository.dart';
import '../models/listing_model.dart';
import '../services/api/listing_api_service.dart';

class ListingRepository implements IListingRepository {
  ListingRepository(this._apiService);
  final ListingApiService _apiService;

  @override
  Future<List<ListingModel>> getListings({
    String? categoryId,
    int page = 1,
  }) async {
    final data = await _apiService.getListings(
      categoryId: categoryId,
      page: page,
    );
    return data.map(ListingModel.fromJson).toList();
  }

  @override
  Future<ListingModel> getListing(String id) async {
    final data = await _apiService.getListing(id);
    return ListingModel.fromJson(data);
  }

  @override
  Future<ListingModel> createListing(Map<String, dynamic> data) async {
    final result = await _apiService.createListing(data);
    return ListingModel.fromJson(result);
  }

  @override
  Future<void> deleteListing(String id) => _apiService.deleteListing(id);

  @override
  Future<List<ListingModel>> getMyListings() async {
    final data = await _apiService.getMyListings();
    return data.map(ListingModel.fromJson).toList();
  }

  @override
  Future<List<ListingModel>> getSavedListings() async {
    final data = await _apiService.getSavedListings();
    return data.map(ListingModel.fromJson).toList();
  }

  @override
  Future<void> toggleSaved(String listingId) =>
      _apiService.toggleSaved(listingId);
}
