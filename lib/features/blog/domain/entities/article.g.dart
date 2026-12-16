// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'article.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Article _$ArticleFromJson(Map<String, dynamic> json) => _Article(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  tags: json['tags'] as String?,
  category: json['category'] as String?,
  articleType: json['articleType'] as String?,
  publishDate: json['publishDate'] as String?,
  previewImage: json['previewImage'] as String?,
  createdAt: json['createdAt'] as String,
  designer: json['designer'] == null
      ? null
      : ArticleDesigner.fromJson(json['designer'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ArticleToJson(_Article instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'tags': instance.tags,
  'category': instance.category,
  'articleType': instance.articleType,
  'publishDate': instance.publishDate,
  'previewImage': instance.previewImage,
  'createdAt': instance.createdAt,
  'designer': instance.designer,
};

_ArticleDesigner _$ArticleDesignerFromJson(Map<String, dynamic> json) =>
    _ArticleDesigner(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$ArticleDesignerToJson(_ArticleDesigner instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};
