import 'package:dio/dio.dart';
import 'package:vy_mobile/core/constants/api_constants.dart';
import 'package:vy_mobile/core/errors/exceptions.dart';
import 'package:vy_mobile/core/network/api_client.dart';
import 'package:vy_mobile/features/blog/domain/entities/article.dart';

class BlogRemoteDatasource {
  final ApiClient _apiClient;

  BlogRemoteDatasource({required this._apiClient});

  Future<List<Article>> getArticles() async {
    try {
      final response = await _apiClient.dio.get(ApiConstants.articlesPublic);
      return (response.data as List)
          .map((e) => Article.fromJson(e))
          .toList();
    } on DioException catch (e) {
      throw ServerException(
        message: e.response?.data?['message'] ?? 'Failed to load articles',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<Map<String, dynamic>> getArticle(int id) async {
    try {
      final response =
          await _apiClient.dio.get('${ApiConstants.articlesPublic}/$id');
      return response.data;
    } on DioException catch (e) {
      throw ServerException(
        message: e.response?.data?['message'] ?? 'Failed to load article',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
