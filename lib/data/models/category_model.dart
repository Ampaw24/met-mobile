import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_model.freezed.dart';
part 'category_model.g.dart';

@freezed
abstract class CategoryModel with _$CategoryModel {
  const factory CategoryModel({
    required String id,
    required String name,
    required String slug,
    String? iconName,
    String? imageUrl,
  }) = _CategoryModel;

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);
}

abstract class AppCategories {
  static const CategoryModel all =
      CategoryModel(id: 'all', name: 'All', slug: 'all');
  static const CategoryModel clothes =
      CategoryModel(id: 'clothes', name: 'Clothes', slug: 'clothes');
  static const CategoryModel shoes =
      CategoryModel(id: 'shoes', name: 'Shoes', slug: 'shoes');
  static const CategoryModel electronics =
      CategoryModel(id: 'electronics', name: 'Electronics', slug: 'electronics');
  static const CategoryModel cosmetics =
      CategoryModel(id: 'cosmetics', name: 'Cosmetics', slug: 'cosmetics');

  static const List<CategoryModel> values = [
    all,
    clothes,
    shoes,
    electronics,
    cosmetics,
  ];
}
