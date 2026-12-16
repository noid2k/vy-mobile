import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vy_mobile/core/models/file_model.dart';

part 'product.freezed.dart';
part 'product.g.dart';

@freezed
abstract class Product with _$Product {
  const factory Product({
    required int id,
    required String name,
    String? description,
    String? details,
    int? quantity,
    String? sizing,
    double? price,
    String? category,
    String? size,
    @Default([]) List<ProductDesigner> designers,
    @Default([]) List<FileModel> files,
    ProductItemType? itemType,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);
}

@freezed
abstract class ProductDesigner with _$ProductDesigner {
  const factory ProductDesigner({
    required int id,
    required String name,
  }) = _ProductDesigner;

  factory ProductDesigner.fromJson(Map<String, dynamic> json) =>
      _$ProductDesignerFromJson(json);
}

@freezed
abstract class ProductItemType with _$ProductItemType {
  const factory ProductItemType({
    required int id,
    required String name,
  }) = _ProductItemType;

  factory ProductItemType.fromJson(Map<String, dynamic> json) =>
      _$ProductItemTypeFromJson(json);
}
