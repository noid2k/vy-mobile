// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_section.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PageSection _$PageSectionFromJson(Map<String, dynamic> json) => _PageSection(
  id: (json['id'] as num).toInt(),
  type: json['type'] as String,
  order: (json['order'] as num).toInt(),
  isEnabled: json['isEnabled'] as bool,
  data: json['data'] as Map<String, dynamic>? ?? const {},
);

Map<String, dynamic> _$PageSectionToJson(_PageSection instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'order': instance.order,
      'isEnabled': instance.isEnabled,
      'data': instance.data,
    };
