import 'package:dio/dio.dart';
import 'package:vy_mobile/core/constants/api_constants.dart';
import 'package:vy_mobile/core/storage/token_storage.dart';
import 'package:vy_mobile/core/utils/logger.dart';

class AuthInterceptor extends Interceptor {
  final TokenStorage _tokenStorage;
  final Dio _refreshDio;

  AuthInterceptor({
    required this._tokenStorage,
    required this._refreshDio,
  });

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final accessToken = await _tokenStorage.getAccessToken();
    if (accessToken != null && accessToken.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _extractAndSaveTokensFromCookies(response);
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      try {
        final refreshToken = await _tokenStorage.getRefreshToken();
        if (refreshToken == null || refreshToken.isEmpty) {
          return handler.next(err);
        }

        final refreshResponse = await _refreshDio.get(
          '${ApiConstants.baseUrl}${ApiConstants.refresh}',
          options: Options(headers: {
            'Cookie': 'refreshToken=$refreshToken',
          }),
        );

        if (refreshResponse.statusCode == 200) {
          final newAccessToken = refreshResponse.data['accessToken'] as String;
          final newRefreshToken =
              refreshResponse.data['refreshToken'] as String;

          await _tokenStorage.saveTokens(
            accessToken: newAccessToken,
            refreshToken: newRefreshToken,
          );

          // Retry the original request with new token
          final options = err.requestOptions;
          options.headers['Authorization'] = 'Bearer $newAccessToken';

          final retryResponse = await _refreshDio.fetch(options);
          return handler.resolve(retryResponse);
        }
      } catch (e) {
        Log.e('Token refresh failed', e);
        await _tokenStorage.clearTokens();
      }
    }
    handler.next(err);
  }

  void _extractAndSaveTokensFromCookies(Response response) {
    final cookies = response.headers['set-cookie'];
    if (cookies == null) return;

    String? accessToken;
    String? refreshToken;

    for (final cookie in cookies) {
      if (cookie.startsWith('accessToken=')) {
        accessToken = cookie.split('=')[1].split(';')[0];
      }
      if (cookie.startsWith('refreshToken=')) {
        refreshToken = cookie.split('=')[1].split(';')[0];
      }
    }

    if (accessToken != null && refreshToken != null) {
      _tokenStorage.saveTokens(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );
    }
  }
}
