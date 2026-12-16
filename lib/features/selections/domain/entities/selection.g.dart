// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Selection _$SelectionFromJson(Map<String, dynamic> json) => _Selection(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  description: json['description'] as String,
  season: json['season'] as String?,
  previewImageUrl: json['previewImageUrl'] as String?,
  createdAt: json['createdAt'] as String,
  itemCount: (json['itemCount'] as num?)?.toInt() ?? 0,
  itemTypes:
      (json['itemTypes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$SelectionToJson(_Selection instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'season': instance.season,
      'previewImageUrl': instance.previewImageUrl,
      'createdAt': instance.createdAt,
      'itemCount': instance.itemCount,
      'itemTypes': instance.itemTypes,
    };
