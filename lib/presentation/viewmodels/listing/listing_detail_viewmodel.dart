import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/listing_model.dart';
import '../../../providers/repository_providers.dart';

class ListingDetailState {
  const ListingDetailState({
    this.listing,
    this.currentImageIndex = 0,
    this.isSaved = false,
    this.isLoading = false,
    this.errorMessage,
  });

  final ListingModel? listing;
  final int currentImageIndex;
  final bool isSaved;
  final bool isLoading;
  final String? errorMessage;

  ListingDetailState copyWith({
    ListingModel? listing,
    int? currentImageIndex,
    bool? isSaved,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ListingDetailState(
      listing: listing ?? this.listing,
      currentImageIndex: currentImageIndex ?? this.currentImageIndex,
      isSaved: isSaved ?? this.isSaved,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class ListingDetailNotifier extends StateNotifier<ListingDetailState> {
  ListingDetailNotifier(this._ref, this._listingId)
      : super(const ListingDetailState()) {
    fetchListing();
  }

  final Ref _ref;
  final String _listingId;

  Future<void> fetchListing() async {
    state = state.copyWith(isLoading: true);
    try {
      final listing =
          await _ref.read(listingRepositoryProvider).getListing(_listingId);
      state = state.copyWith(listing: listing, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  void setImageIndex(int index) =>
      state = state.copyWith(currentImageIndex: index);

  Future<void> toggleSaved() async {
    if (state.listing == null) return;
    state = state.copyWith(isSaved: !state.isSaved);
    try {
      await _ref
          .read(listingRepositoryProvider)
          .toggleSaved(_listingId);
    } catch (_) {
      state = state.copyWith(isSaved: !state.isSaved);
    }
  }
}

final listingDetailNotifierProvider = StateNotifierProvider.autoDispose
    .family<ListingDetailNotifier, ListingDetailState, String>(
  (ref, listingId) => ListingDetailNotifier(ref, listingId),
);
