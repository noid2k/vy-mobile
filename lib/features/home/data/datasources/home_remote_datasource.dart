import 'package:vy_mobile/features/community/community.dart';
import 'package:dio/dio.dart';
import 'package:vy_mobile/core/constants/api_constants.dart';
import 'package:vy_mobile/core/errors/exceptions.dart';
import 'package:vy_mobile/core/network/api_client.dart';
import 'package:vy_mobile/features/home/data/models/home_page_model.dart';

class HomeRemoteDatasource {
  final ApiClient _apiClient;

  HomeRemoteDatasource({required this._apiClient});

  Future<HomePageModel> getHomePage() async {
    try {
      try {
        return HomePageModel.fromJson(await community.request('home'));
      } on DioException catch (e) {
        if (e.response?.statusCode != 404) rethrow;
      }
      final response = await _apiClient.dio.get(
        ApiConstants.homePage,
        queryParameters: {'mode': 'published'},
      );
      return HomePageModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(
        message: e.response?.data?['message'] ?? 'Failed to load home page',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
