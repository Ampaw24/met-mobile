import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_model.freezed.dart';
part 'listing_model.g.dart';

enum ListingCondition {
  @JsonValue('brand_new') brandNew,
  @JsonValue('like_new') likeNew,
  @JsonValue('good') good,
  @JsonValue('fair') fair,
  @JsonValue('poor') poor,
}

extension ListingConditionLabel on ListingCondition {
  String get label {
    return switch (this) {
      ListingCondition.brandNew => 'Brand New',
      ListingCondition.likeNew => 'Used - Like New',
      ListingCondition.good => 'Used - Good',
      ListingCondition.fair => 'Used - Fair',
      ListingCondition.poor => 'Used - Poor',
    };
  }
}

enum ListingStatus {
  @JsonValue('active') active,
  @JsonValue('sold') sold,
  @JsonValue('pending') pending,
  @JsonValue('draft') draft,
}

@freezed
abstract class ListingModel with _$ListingModel {
  const factory ListingModel({
    required String id,
    required String title,
    required double price,
    required ListingCondition condition,
    required ListingStatus status,
    required String categoryId,
    required String sellerId,
    required List<String> imageUrls,
    String? description,
    String? location,
    @Default(0.0) double rating,
    @Default(0) int viewCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ListingModel;

  factory ListingModel.fromJson(Map<String, dynamic> json) =>
      _$ListingModelFromJson(json);
}
