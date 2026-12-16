// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Product _$ProductFromJson(Map<String, dynamic> json) => _Product(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  description: json['description'] as String?,
  details: json['details'] as String?,
  quantity: (json['quantity'] as num?)?.toInt(),
  sizing: json['sizing'] as String?,
  price: (json['price'] as num?)?.toDouble(),
  category: json['category'] as String?,
  size: json['size'] as String?,
  designers:
      (json['designers'] as List<dynamic>?)
          ?.map((e) => ProductDesigner.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  files:
      (json['files'] as List<dynamic>?)
          ?.map((e) => FileModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  itemType: json['itemType'] == null
      ? null
      : ProductItemType.fromJson(json['itemType'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ProductToJson(_Product instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'details': instance.details,
  'quantity': instance.quantity,
  'sizing': instance.sizing,
  'price': instance.price,
  'category': instance.category,
  'size': instance.size,
  'designers': instance.designers,
  'files': instance.files,
  'itemType': instance.itemType,
};

_ProductDesigner _$ProductDesignerFromJson(Map<String, dynamic> json) =>
    _ProductDesigner(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$ProductDesignerToJson(_ProductDesigner instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_ProductItemType _$ProductItemTypeFromJson(Map<String, dynamic> json) =>
    _ProductItemType(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$ProductItemTypeToJson(_ProductItemType instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};
