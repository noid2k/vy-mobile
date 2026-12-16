// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'designer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Designer _$DesignerFromJson(Map<String, dynamic> json) => _Designer(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  bio: json['bio'] as String?,
  videoUrl: json['videoUrl'] as String?,
  originCountry: json['origin_country'] as String?,
  originYear: json['origin_year'] as String?,
  type: json['type'] as String?,
  leadDesigner: json['leadDesigner'] as String?,
  products: json['products'] as String?,
  team: json['team'] as String?,
  stores: json['stores'] as String?,
  files:
      (json['files'] as List<dynamic>?)
          ?.map((e) => FileModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  createdAt: json['createdAt'] as String?,
);

Map<String, dynamic> _$DesignerToJson(_Designer instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'bio': instance.bio,
  'videoUrl': instance.videoUrl,
  'origin_country': instance.originCountry,
  'origin_year': instance.originYear,
  'type': instance.type,
  'leadDesigner': instance.leadDesigner,
  'products': instance.products,
  'team': instance.team,
  'stores': instance.stores,
  'files': instance.files,
  'createdAt': instance.createdAt,
};
