import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/listing_model.dart';
import '../../../providers/repository_providers.dart';

class HomeState {
  const HomeState({
    this.listings = const [],
    this.selectedCategoryId = 'all',
    this.isLoading = false,
    this.errorMessage,
  });

  final List<ListingModel> listings;
  final String selectedCategoryId;
  final bool isLoading;
  final String? errorMessage;

  HomeState copyWith({
    List<ListingModel>? listings,
    String? selectedCategoryId,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return HomeState(
      listings: listings ?? this.listings,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  CategoryModel get selectedCategory => AppCategories.values.firstWhere(
        (c) => c.id == selectedCategoryId,
        orElse: () => AppCategories.all,
      );
}

class HomeNotifier extends StateNotifier<HomeState> {
  HomeNotifier(this._ref) : super(const HomeState()) {
    fetchListings();
  }

  final Ref _ref;

  Future<void> fetchListings({String? categoryId}) async {
    final catId = categoryId ?? state.selectedCategoryId;
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final listings = await _ref
          .read(listingRepositoryProvider)
          .getListings(categoryId: catId == 'all' ? null : catId);
      state = state.copyWith(listings: listings, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  Future<void> selectCategory(String categoryId) async {
    state = state.copyWith(selectedCategoryId: categoryId);
    await fetchListings(categoryId: categoryId);
  }

  Future<void> refresh() => fetchListings();
}

final homeNotifierProvider =
    StateNotifierProvider<HomeNotifier, HomeState>(
  (ref) => HomeNotifier(ref),
);
