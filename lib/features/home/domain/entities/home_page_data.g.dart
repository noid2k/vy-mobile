// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_page_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HomePageData _$HomePageDataFromJson(Map<String, dynamic> json) =>
    _HomePageData(
      id: (json['id'] as num).toInt(),
      slug: json['slug'] as String,
      status: json['status'] as String,
      version: (json['version'] as num).toInt(),
      hero: json['hero'] as Map<String, dynamic>?,
      about: json['about'] as Map<String, dynamic>?,
      bottomImage: json['bottomImage'] as String?,
      sections:
          (json['sections'] as List<dynamic>?)
              ?.map((e) => PageSection.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$HomePageDataToJson(_HomePageData instance) =>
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
