// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_page_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HomePageModel _$HomePageModelFromJson(Map<String, dynamic> json) =>
    _HomePageModel(
      id: (json['id'] as num).toInt(),
      slug: json['slug'] as String,
      status: json['status'] as String,
      version: (json['version'] as num).toInt(),
      hero: json['hero'] as Map<String, dynamic>?,
      about: json['about'] as Map<String, dynamic>?,
      bottomImage: json['bottomImage'] as String?,
      sections:
          (json['sections'] as List<dynamic>?)
              ?.map((e) => PageSectionModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$HomePageModelToJson(_HomePageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'status': instance.status,
      'version': instance.version,
      'hero': instance.hero,
      'about': instance.about,
      'bottomImage': instance.bottomImage,
      'sections': instance.sections,
      'updatedAt': instance.updatedAt,
    };

_PageSectionModel _$PageSectionModelFromJson(Map<String, dynamic> json) =>
    _PageSectionModel(
      id: (json['id'] as num).toInt(),
      type: json['type'] as String,
      order: (json['order'] as num).toInt(),
      isEnabled: json['isEnabled'] as bool,
      data: json['data'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$PageSectionModelToJson(_PageSectionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'order': instance.order,
      'isEnabled': instance.isEnabled,
      'data': instance.data,
    };
