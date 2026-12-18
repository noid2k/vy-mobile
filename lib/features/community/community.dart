import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:vy_mobile/core/constants/api_constants.dart';
import 'package:vy_mobile/core/theme/app_fonts.dart';
import 'package:vy_mobile/core/network/storefront_access.dart';

typedef Json = Map<String, dynamic>;
const mono = TextStyle(
  fontFamily: AppFonts.robotoMono,
  fontSize: 13,
  color: Colors.black,
);

CommunityApi community = CommunityApi();

class CommunityApi {
  final reactions = ValueNotifier(0);
  final boards = ValueNotifier(0);
  final liked = <int>{}, following = <int>{};
  final _pending = <String>{};
  int _revision = 0;
  bool get signedIn => _token != null;
  Future<bool> get authenticated async {
    await _ready;
    return signedIn;
  }

  Future<Json> batch(Json params) async {
    final revision = _revision;
    final result = await request('feed', params);
    if (revision == _revision && signedIn && result['authenticated'] == true) {
      liked
        ..clear()
        ..addAll((result['liked'] as List).cast<int>());
      following
        ..clear()
        ..addAll((result['following'] as List).cast<int>());
      reactions.value++;
    }
    return result;
  }

  Future<void> sync() async {
    if (await authenticated) await batch({'mode': 'for-you', 'size': 1});
  }

  Future<void> toggle(String kind, int id, {bool? desired}) async {
    final ids = kind == 'like' ? liked : following;
    final key = '$kind/$id';
    if (!_pending.add(key)) return;
    final session = changed.value;
    try {
      final active = desired ?? !ids.contains(id);
      await signal(kind, id, active);
      if (session != changed.value) return;
      if (active) {
        ids.add(id);
      } else {
        ids.remove(id);
      }
      _revision++;
      reactions.value++;
    } finally {
      _pending.remove(key);
    }
  }

  final changed = ValueNotifier(0);
  final published = ValueNotifier(0);
  final _storage = const FlutterSecureStorage();
  final Dio _client;
  late final access = StorefrontAccess(_client);
  Future<dynamic> publicData(String path) async {
    return (await access.send(
      (options) => _client.get<dynamic>(
        '${ApiConstants.baseUrl}/$path',
        options: options,
      ),
    )).data;
  }

  CommunityApi({Dio? client})
    : _client =
          client ??
          Dio(
            BaseOptions(
              baseUrl: '${ApiConstants.baseUrl}/community/',
              connectTimeout: const Duration(seconds: 12),
              receiveTimeout: const Duration(seconds: 15),
            ),
          );
  String? _token;
  late String _guest;
  late final Future<void> _ready = _restore();
  Future<void> _restore() async {
    _token = await _storage.read(key: 'vySession');
    final id = await _storage.read(key: 'vyGuest');
    if (id != null) {
      _guest = id;
    } else {
      await _resetGuest();
    }
  }

  Future<void> _resetGuest() async {
    final rand = Random.secure();
    _guest = List.generate(
      16,
      (_) => rand.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
    await _storage.write(key: 'vyGuest', value: _guest);
  }

  Future<Json> request(String path, [Object? data, String? method]) async {
    await _ready;
    final session = _token;
    Response<Json> response;
    try {
      response = await access.send(
        (options) => _client.request<Json>(
          path,
          data: data,
          options: options.copyWith(
            method: method ?? (data == null ? 'GET' : 'POST'),
            headers: {
              ...?options.headers,
              'X-VY-Client': 'mobile',
              'X-VY-Guest': _guest,
              if (_token != null) 'Authorization': 'Bearer $_token',
            },
          ),
        ),
      );
    } on DioException catch (e) {
      if (StorefrontAccess.isLocked(e)) rethrow;
      if (e.response?.statusCode == 401 &&
          _token != null &&
          session == _token &&
          path != 'login') {
        await _session(null);
      }
      rethrow;
    }
    final body = response.data!;
    if (path == 'register' ||
        path == 'login' ||
        path == 'logout' ||
        ((path == 'me' && body['profile'] == null ||
                path == 'feed' && body['authenticated'] == false) &&
            session == _token &&
            _token != null)) {
      await _session(body['token']);
    }
    if (path == 'brand' || path == 'items') {
      published.value++;
      changed.value++;
    }
    return body;
  }

  Future<void> _session(String? token) async {
    _token = token;
    _revision++;
    liked.clear();
    following.clear();
    await _storage.write(key: 'vySession', value: _token);
    await _resetGuest();
    changed.value++;
    reactions.value++;
    boards.value++;
  }

  Future<String> upload(List<int> bytes) async {
    final body = await request(
      'image',
      FormData.fromMap({
        'image': MultipartFile.fromBytes(bytes, filename: 'photo'),
      }),
    );
    return body['url'] as String;
  }

  Future<void> signal(String kind, int id, [bool active = true]) async {
    await request('signals', {'kind': kind, 'id': id, 'active': active});
  }

  Future<void> seen(String kind, int id) async {
    try {
      await signal(kind, id);
    } catch (_) {
      /* Optional impressions must never block navigation. */
    }
  }
}

String message(Object error) {
  if (error is DioException) {
    final data = error.response?.data;
    if (error.response?.statusCode == 401) {
      return 'Войдите в аккаунт или проверьте почту и пароль.';
    }
    if (data is Map && data['message'] is String) return data['message'];
    if (error.response?.statusCode == 400) {
      return 'Проверьте поля и ссылки HTTPS.';
    }
  }
  return 'Нет связи с сервером. Попробуйте ещё раз.';
}

String price(num value) => value == 0
    ? 'По запросу'
    : r'$' + value.toStringAsFixed(value % 1 == 0 ? 0 : 2);

class DropImage extends StatelessWidget {
  const DropImage(this.url, {super.key, this.fit = BoxFit.contain, this.ready});
  final VoidCallback? ready;
  final String url;
  final BoxFit fit;
  @override
  Widget build(BuildContext context) => url.isEmpty
      ? const Center(child: Icon(Icons.image_outlined))
      : Image.network(
          url,
          headers: community.access.headers(Uri.tryParse(url)),
          cacheWidth:
              (MediaQuery.sizeOf(context).width *
                      MediaQuery.devicePixelRatioOf(context))
                  .round()
                  .clamp(480, 1280),
          frameBuilder: ready == null
              ? null
              : (_, child, frame, sync) {
                  if (frame == 0) {
                    WidgetsBinding.instance.addPostFrameCallback(
                      (_) => ready?.call(),
                    );
                  }
                  return child;
                },
          color: fit == BoxFit.contain ? const Color(0xfff3f3f1) : null,
          colorBlendMode: BlendMode.modulate,
          fit: fit,
          width: double.infinity,
          height: double.infinity,
          errorBuilder: (_, _, _) =>
              const Center(child: Icon(Icons.broken_image_outlined)),
        );
}

// The API accepts up to 500 excluded IDs. Older pages are ordered by item ID.
Json feedWindow(List<int> ids) {
  if (ids.length <= 500) return {'exclude': ids};
  final sorted = [...ids]..sort();
  final before = sorted[399] + 1;
  return {'before': before, 'exclude': ids.where((id) => id < before).toList()};
}
