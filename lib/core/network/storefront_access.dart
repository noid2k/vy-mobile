import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:vy_mobile/core/constants/api_constants.dart';

/// The storefront pass is independent of the member's profile session.
class StorefrontAccess {
  StorefrontAccess(this._client);

  final Dio _client;
  static const _storage = FlutterSecureStorage();
  static const _name = '__Host-vy_access';
  static final _site = Uri.parse(ApiConstants.baseUrl);
  static final _key = 'vyAccess:${_site.origin}';
  final locked = ValueNotifier(false);
  String? _pass;
  late final Future<void> ready = _restore();

  Future<void> _restore() async {
    _pass = await _storage.read(key: _key);
  }

  static bool isLocked(DioException error) {
    final data = error.response?.data;
    return error.response?.statusCode == 401 &&
        data is Map &&
        data['message'] == 'Временно закрыто. Войдите по коду на vyorld.com.';
  }

  Map<String, String> headers(Uri? uri) {
    final pass = _pass;
    if (pass == null ||
        uri == null ||
        uri.scheme != 'https' ||
        uri.origin != _site.origin) {
      return const {};
    }
    final expires = int.tryParse(pass.split('.').first);
    if (expires == null ||
        expires <= DateTime.now().millisecondsSinceEpoch ~/ 1000) {
      return const {};
    }
    return {'Cookie': '$_name=$pass'};
  }

  Future<T> send<T>(Future<T> Function(Options options) request) async {
    await ready;
    final sent = _pass;
    try {
      return await request(
        Options(headers: headers(_site), followRedirects: false),
      );
    } on DioException catch (error) {
      // Ignore late failures from requests started before a successful unlock.
      if (isLocked(error) && sent == _pass && !locked.value) {
        _pass = null;
        locked.value = true;
        await _storage.delete(key: _key);
      }
      rethrow;
    }
  }

  Future<void> recheck() async {
    try {
      await send(
        (options) => _client.get<dynamic>(
          '${ApiConstants.baseUrl}/community/home',
          options: options,
        ),
      );
      locked.value = false;
    } on DioException {
      // A network failure must not grant access or invalidate a member session.
    }
  }

  Future<String?> unlock(String code) async {
    const failed = 'Не удалось войти. Повторите позже.';
    try {
      final result = await _client.post<dynamic>(
        '${_site.origin}/_entry/unlock',
        data: {'code': code.trim()},
        options: Options(
          contentType: Headers.jsonContentType,
          headers: {'Origin': _site.origin},
          followRedirects: false,
          responseType: ResponseType.plain,
        ),
      );
      if (result.statusCode != 204) return failed;
      for (final raw
          in result.headers[HttpHeaders.setCookieHeader] ?? const <String>[]) {
        final cookie = Cookie.fromSetCookieValue(raw);
        if (cookie.name != _name ||
            !cookie.secure ||
            !cookie.httpOnly ||
            cookie.domain != null ||
            cookie.path != '/' ||
            !RegExp(r'^\d{10}\.[0-9a-f]{32}\.[0-9a-f]{64}$')
                .hasMatch(cookie.value)) {
          continue;
        }
        await _storage.write(key: _key, value: cookie.value);
        _pass = cookie.value;
        locked.value = false;
        return null;
      }
      return failed;
    } on DioException catch (e) {
      return switch (e.response?.statusCode) {
        401 => 'Неверный код. Попробуйте ещё раз.',
        429 => 'Слишком много попыток. Подождите минуту.',
        null => 'Проверьте подключение и попробуйте ещё раз.',
        _ => failed,
      };
    } catch (_) {
      return failed;
    }
  }
}
