import 'package:dio/dio.dart';
import 'package:vy_mobile/core/constants/api_constants.dart';
import 'package:vy_mobile/core/errors/exceptions.dart';
import 'package:vy_mobile/core/network/api_client.dart';
import 'package:vy_mobile/features/auth/data/models/login_response_model.dart';

class AuthRemoteDatasource {
  final ApiClient _apiClient;

  AuthRemoteDatasource({required this._apiClient});

  Future<LoginResponseModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.dio.post(
        ApiConstants.login,
        data: {'email': email, 'password': password},
      );

      return LoginResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(
        message: e.response?.data?['message'] ?? 'Login failed',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<bool> verifyToken() async {
    try {
      await _apiClient.dio.get('/auth/protected');
      return true;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw const UnauthorizedException();
      }
      throw ServerException(
        message: e.message ?? 'Token verification failed',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
