import 'package:dio/dio.dart';
import 'package:vy_mobile/core/constants/api_constants.dart';
import 'package:vy_mobile/core/errors/exceptions.dart';
import 'package:vy_mobile/core/models/paginated_response.dart';
import 'package:vy_mobile/core/network/api_client.dart';
import 'package:vy_mobile/features/designers/domain/entities/designer.dart';

class DesignersRemoteDatasource {
  final ApiClient _apiClient;

  DesignersRemoteDatasource({required this._apiClient});

  Future<PaginatedResponse<Designer>> getDesigners({
    int page = 1,
    int pageSize = 20,
    String? search,
  }) async {
    try {
      final response = await _apiClient.dio.get(
        ApiConstants.designers,
        queryParameters: {
          'page': page,
          'pageSize': pageSize,
          if (search != null && search.isNotEmpty) 'search': search,
        },
      );
      return PaginatedResponse.fromJson(
        response.data,
        (json) => Designer.fromJson(json),
      );
    } on DioException catch (e) {
      throw ServerException(
        message: e.response?.data?['message'] ?? 'Failed to load designers',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<Designer> getDesigner(int id) async {
    try {
      final response =
          await _apiClient.dio.get('${ApiConstants.designers}/$id');
      return Designer.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(
        message: e.response?.data?['message'] ?? 'Failed to load designer',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
