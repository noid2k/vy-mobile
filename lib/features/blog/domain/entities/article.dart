import 'package:freezed_annotation/freezed_annotation.dart';

part 'article.freezed.dart';
part 'article.g.dart';

@freezed
abstract class Article with _$Article {
  const factory Article({
    required int id,
    required String title,
    String? tags,
    String? category,
    String? articleType,
    String? publishDate,
    String? previewImage,
    required String createdAt,
    ArticleDesigner? designer,
  }) = _Article;

  factory Article.fromJson(Map<String, dynamic> json) =>
      _$ArticleFromJson(json);
}

@freezed
abstract class ArticleDesigner with _$ArticleDesigner {
  const factory ArticleDesigner({
    required int id,
    required String name,
  }) = _ArticleDesigner;

  factory ArticleDesigner.fromJson(Map<String, dynamic> json) =>
      _$ArticleDesignerFromJson(json);
}
