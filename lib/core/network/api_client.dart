import 'package:dio/dio.dart';
import 'package:vy_mobile/core/constants/api_constants.dart';
import 'package:vy_mobile/core/network/auth_interceptor.dart';
import 'package:vy_mobile/core/network/error_interceptor.dart';
import 'package:vy_mobile/core/storage/token_storage.dart';

class ApiClient {
  late final Dio dio;
  late final Dio _refreshDio;

  ApiClient({required TokenStorage tokenStorage}) {
    _refreshDio = Dio(BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ));

    dio = Dio(BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ));

    dio.interceptors.addAll([
      ErrorInterceptor(),
      AuthInterceptor(
        tokenStorage: tokenStorage,
        refreshDio: _refreshDio,
      ),
    ]);
  }
}
