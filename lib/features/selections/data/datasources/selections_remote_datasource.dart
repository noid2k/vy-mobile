import 'package:dio/dio.dart';
import 'package:vy_mobile/core/constants/api_constants.dart';
import 'package:vy_mobile/core/errors/exceptions.dart';
import 'package:vy_mobile/core/network/api_client.dart';
import 'package:vy_mobile/features/selections/domain/entities/selection.dart';

class SelectionsRemoteDatasource {
  final ApiClient _apiClient;

  SelectionsRemoteDatasource({required this._apiClient});

  Future<List<Selection>> getSelections() async {
    try {
      final response =
          await _apiClient.dio.get(ApiConstants.selectionsPublic);
      return (response.data as List)
          .map((e) => Selection.fromJson(e))
          .toList();
    } on DioException catch (e) {
      throw ServerException(
        message: e.response?.data?['message'] ?? 'Failed to load selections',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<Map<String, dynamic>> getSelection(int id) async {
    try {
      final response =
          await _apiClient.dio.get('${ApiConstants.selectionsPublic}/$id');
      return response.data;
    } on DioException catch (e) {
      throw ServerException(
        message: e.response?.data?['message'] ?? 'Failed to load selection',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
