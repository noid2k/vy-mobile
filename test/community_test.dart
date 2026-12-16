import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vy_mobile/features/community/community.dart';

void main() {
  test('guest is stable until registration and mobile session survives restart until logout', () async {
    FlutterSecureStorage.setMockInitialValues({});
    final requests = <RequestOptions>[];
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          requests.add(request);
          handler.resolve(
            Response<Json>(
              requestOptions: request,
              statusCode: 200,
              data: request.path == 'register'
                  ? {'token': 'test-session'}
                  : {'ok': true},
            ),
          );
        },
      ),
    );
    final api = CommunityApi(client: dio);
    await api.request('feed', {});
    final guest = requests.single.headers['X-VY-Guest'];
    expect(guest, matches(RegExp(r'^[0-9a-f]{32}$')));
    expect(requests.single.headers['X-VY-Client'], 'mobile');
    expect(requests.single.headers['Authorization'], isNull);
    await api.request('register', {'username': 'viewer'});
    expect(requests.last.headers['X-VY-Guest'], guest);
    final restarted = CommunityApi(client: dio);
    await restarted.signal('like', 42);
    expect(requests.last.headers['Authorization'], 'Bearer test-session');
    expect(requests.last.headers['X-VY-Guest'], isNot(guest));
    expect(requests.last.data, {'kind': 'like', 'id': 42, 'active': true});
    await restarted.request('logout', {});
    await CommunityApi(client: dio).request('feed', {});
    expect(requests.last.headers['Authorization'], isNull);
  });
  test('display prices without dropping cents', () {
    expect(price(0), 'По запросу');
    expect(price(42), r'$42');
    expect(price(42.5), r'$42.50');
  });
}
