import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/listing_model.dart';
import '../../../data/models/user_model.dart';
import '../../../providers/repository_providers.dart';
import '../auth/auth_viewmodel.dart';

class ProfileState {
  const ProfileState({
    this.user,
    this.myListings = const [],
    this.savedItems = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  final UserModel? user;
  final List<ListingModel> myListings;
  final List<ListingModel> savedItems;
  final bool isLoading;
  final String? errorMessage;

  ProfileState copyWith({
    UserModel? user,
    List<ListingModel>? myListings,
    List<ListingModel>? savedItems,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ProfileState(
      user: user ?? this.user,
      myListings: myListings ?? this.myListings,
      savedItems: savedItems ?? this.savedItems,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class ProfileNotifier extends StateNotifier<ProfileState> {
  ProfileNotifier(this._ref) : super(const ProfileState()) {
    fetchProfile();
  }

  final Ref _ref;

  Future<void> fetchProfile() async {
    state = state.copyWith(isLoading: true);
    try {
      final results = await Future.wait([
        _ref.read(listingRepositoryProvider).getMyListings(),
        _ref.read(listingRepositoryProvider).getSavedListings(),
      ]);
      state = state.copyWith(
        myListings: results[0],
        savedItems: results[1],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  Future<void> logout() async {
    await _ref.read(authNotifierProvider.notifier).logout();
  }
}

final profileNotifierProvider =
    StateNotifierProvider.autoDispose<ProfileNotifier, ProfileState>(
  (ref) => ProfileNotifier(ref),
);
