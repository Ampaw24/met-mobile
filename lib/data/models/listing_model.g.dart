// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListingModel _$ListingModelFromJson(Map<String, dynamic> json) =>
    _ListingModel(
      id: json['id'] as String,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      condition: $enumDecode(_$ListingConditionEnumMap, json['condition']),
      status: $enumDecode(_$ListingStatusEnumMap, json['status']),
      categoryId: json['categoryId'] as String,
      sellerId: json['sellerId'] as String,
      imageUrls: (json['imageUrls'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      description: json['description'] as String?,
      location: json['location'] as String?,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      viewCount: (json['viewCount'] as num?)?.toInt() ?? 0,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$ListingModelToJson(_ListingModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'price': instance.price,
      'condition': _$ListingConditionEnumMap[instance.condition]!,
      'status': _$ListingStatusEnumMap[instance.status]!,
      'categoryId': instance.categoryId,
      'sellerId': instance.sellerId,
      'imageUrls': instance.imageUrls,
      'description': instance.description,
      'location': instance.location,
      'rating': instance.rating,
      'viewCount': instance.viewCount,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$ListingConditionEnumMap = {
  ListingCondition.brandNew: 'brand_new',
  ListingCondition.likeNew: 'like_new',
  ListingCondition.good: 'good',
  ListingCondition.fair: 'fair',
  ListingCondition.poor: 'poor',
};

const _$ListingStatusEnumMap = {
  ListingStatus.active: 'active',
  ListingStatus.sold: 'sold',
  ListingStatus.pending: 'pending',
  ListingStatus.draft: 'draft',
};
