import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../../providers/repository_providers.dart';

enum PostItemStep { photos, details, review }

class PostItemState {
  const PostItemState({
    this.photos = const [],
    this.title = '',
    this.categoryId = '',
    this.price = '',
    this.condition = '',
    this.description = '',
    this.step = PostItemStep.photos,
    this.isSubmitting = false,
    this.isSuccess = false,
    this.errorMessage,
  });

  final List<XFile> photos;
  final String title;
  final String categoryId;
  final String price;
  final String condition;
  final String description;
  final PostItemStep step;
  final bool isSubmitting;
  final bool isSuccess;
  final String? errorMessage;

  PostItemState copyWith({
    List<XFile>? photos,
    String? title,
    String? categoryId,
    String? price,
    String? condition,
    String? description,
    PostItemStep? step,
    bool? isSubmitting,
    bool? isSuccess,
    String? errorMessage,
    bool clearError = false,
  }) {
    return PostItemState(
      photos: photos ?? this.photos,
      title: title ?? this.title,
      categoryId: categoryId ?? this.categoryId,
      price: price ?? this.price,
      condition: condition ?? this.condition,
      description: description ?? this.description,
      step: step ?? this.step,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSuccess: isSuccess ?? this.isSuccess,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

class PostItemNotifier extends StateNotifier<PostItemState> {
  PostItemNotifier(this._ref) : super(const PostItemState());

  final Ref _ref;

  void addPhotos(List<XFile> files) {
    final updated = [...state.photos, ...files];
    if (updated.length > 8) {
      state = state.copyWith(
          photos: updated.take(8).toList(),
          errorMessage: 'Maximum 8 photos allowed');
    } else {
      state = state.copyWith(photos: updated, clearError: true);
    }
  }

  void removePhoto(int index) {
    final updated = [...state.photos]..removeAt(index);
    state = state.copyWith(photos: updated);
  }

  void setTitle(String v) => state = state.copyWith(title: v);
  void setCategoryId(String v) => state = state.copyWith(categoryId: v);
  void setPrice(String v) => state = state.copyWith(price: v);
  void setCondition(String v) => state = state.copyWith(condition: v);
  void setDescription(String v) => state = state.copyWith(description: v);

  void goToDetails() => state = state.copyWith(step: PostItemStep.details);
  void goToReview() => state = state.copyWith(step: PostItemStep.review);
  void goBack() {
    if (state.step == PostItemStep.review) {
      state = state.copyWith(step: PostItemStep.details);
    } else if (state.step == PostItemStep.details) {
      state = state.copyWith(step: PostItemStep.photos);
    }
  }

  Future<void> submitListing() async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      await _ref.read(listingRepositoryProvider).createListing({
        'title': state.title,
        'category_id': state.categoryId,
        'price': double.tryParse(state.price) ?? 0,
        'condition': state.condition,
        'description': state.description,
      });
      state = state.copyWith(isSubmitting: false, isSuccess: true);
    } catch (e) {
      state = state.copyWith(isSubmitting: false, errorMessage: e.toString());
    }
  }
}

final postItemNotifierProvider =
    StateNotifierProvider.autoDispose<PostItemNotifier, PostItemState>(
  (ref) => PostItemNotifier(ref),
);
