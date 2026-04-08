import '../../data/models/listing_model.dart';

abstract class IListingRepository {
  Future<List<ListingModel>> getListings({String? categoryId, int page = 1});
  Future<ListingModel> getListing(String id);
  Future<ListingModel> createListing(Map<String, dynamic> data);
  Future<void> deleteListing(String id);
  Future<List<ListingModel>> getMyListings();
  Future<List<ListingModel>> getSavedListings();
  Future<void> toggleSaved(String listingId);
}
