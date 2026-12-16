import 'package:dio/dio.dart';
import 'package:vy_mobile/core/utils/logger.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    Log.d('API Request: ${options.method} ${options.path}');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    Log.d(
      'API Response: ${response.statusCode} ${response.requestOptions.path}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    Log.e(
      'API Error: ${err.requestOptions.method} ${err.requestOptions.path}',
      err.response?.data ?? err.message,
    );
    handler.next(err);
  }
}
