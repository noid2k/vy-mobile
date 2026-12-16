import 'package:dio/dio.dart';
import 'package:vy_mobile/core/constants/api_constants.dart';
import 'package:vy_mobile/core/errors/exceptions.dart';
import 'package:vy_mobile/core/models/paginated_response.dart';
import 'package:vy_mobile/core/network/api_client.dart';
import 'package:vy_mobile/features/store/domain/entities/product.dart';

class StoreRemoteDatasource {
  final ApiClient _apiClient;

  StoreRemoteDatasource({required this._apiClient});

  Future<PaginatedResponse<Product>> getProducts({
    int page = 1,
    int pageSize = 20,
    String? search,
    String? sortKey,
    String? sortOrder,
  }) async {
    try {
      final response = await _apiClient.dio.get(
        ApiConstants.items,
        queryParameters: {
          'page': page,
          'pageSize': pageSize,
          if (search != null && search.isNotEmpty) 'search': search,
          if (sortKey != null) 'sortKey': sortKey,
          if (sortOrder != null) 'sortOrder': sortOrder,
        },
      );
      return PaginatedResponse.fromJson(response.data, _product);
    } on DioException catch (e) {
      throw ServerException(
        message: e.response?.data?['message'] ?? 'Failed to load products',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<Product> getProduct(int id) async {
    try {
      final response = await _apiClient.dio.get('${ApiConstants.items}/$id');
      return _product(response.data);
    } on DioException catch (e) {
      throw ServerException(
        message: e.response?.data?['message'] ?? 'Failed to load product',
        statusCode: e.response?.statusCode,
      );
    }
  }
}

Product _product(Map<String, dynamic> json) => Product.fromJson({
  ...json,
  'price': double.tryParse(json['price'].toString()),
});
