import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vy_mobile/app.dart';
import 'package:vy_mobile/core/di/injection.dart';
import 'package:vy_mobile/core/routing/app_router.dart';
import 'package:vy_mobile/features/community/community.dart';

void main() {
  const message = 'Временно закрыто. Войдите по коду на vyorld.com.';
  const origin = 'https://vyorld.com';
  final pass = "1999999999.${'a' * 32}.${'b' * 64}";
  final cookie = '__Host-vy_access=$pass';
  late Dio dio;
  late bool closed;
  final calls = <RequestOptions>[];
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({'vySession': 'member'});
    closed = true;
    calls.clear();
    dio = Dio(BaseOptions(baseUrl: '$origin/api/community/'));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          calls.add(request);
          void reject(int status, String text) {
            handler.reject(
              DioException(
                requestOptions: request,
                response: Response<Json>(
                  requestOptions: request,
                  statusCode: status,
                  data: {'message': text},
                ),
              ),
            );
          }

          if (request.uri.path == '/_entry/unlock') {
            expect(request.headers['Origin'], origin);
            expect(request.headers.containsKey('Authorization'), isFalse);
            final code = request.data['code'];
            if (code == 'wrong') return reject(401, '');
            if (code == 'busy') return reject(429, '');
            handler.resolve(
              Response(
                requestOptions: request,
                statusCode: 204,
                headers: Headers.fromMap({
                  'set-cookie': [
                    '$cookie; Path=/; Max-Age=604800; Secure; HttpOnly; SameSite=Lax',
                  ],
                }),
              ),
            );
          } else if (closed && request.headers['Cookie'] != cookie) {
            reject(401, message);
          } else if (request.path == 'login') {
            reject(401, 'Wrong password');
          } else {
            handler.resolve(
              Response<Json>(
                requestOptions: request,
                statusCode: 200,
                data: {
                  'sections': [],
                  'boards': [],
                  'profile': {'id': 1},
                },
              ),
            );
          }
        },
      ),
    );
    community = CommunityApi(client: dio);
  });

  testWidgets(
    'locked storefront unlocks and reloads without losing the account',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await configureDependencies();
      addTearDown(() async {
        getIt<AppRouter>().router.dispose();
        await getIt.reset();
      });
      await tester.pumpWidget(const VyApp());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Вход по коду'), findsOneWidget);
      expect(community.signedIn, isTrue);
      final field = find.byType(TextField);
      expect(tester.widget<TextField>(field).obscureText, isTrue);
      for (final code in ['wrong', 'busy', 'valid']) {
        await tester.enterText(field, code);
        await tester.tap(find.text('ВОЙТИ'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        if (code == 'wrong') {
          expect(find.textContaining('Неверный код'), findsOneWidget);
        }
        if (code == 'busy') {
          expect(find.textContaining('Слишком много'), findsOneWidget);
        }
      }
      await tester.pumpAndSettle();
      expect(find.text('Главная'), findsOneWidget);
      expect(calls.last.headers['Cookie'], cookie);
      expect(calls.last.headers['Authorization'], 'Bearer member');
    },
  );

  test('pass survives restart and stays on the exact HTTPS origin', () async {
    await expectLater(
      community.publicData('items/1'),
      throwsA(isA<DioException>()),
    );
    expect(community.access.locked.value, isTrue);
    expect(await community.access.unlock('valid'), isNull);
    community = CommunityApi(client: dio);
    await community.publicData('items/1');
    expect(calls.last.headers['Cookie'], cookie);
    expect(
      community.access.headers(Uri.parse('$origin/editorial/photo'))['Cookie'],
      cookie,
    );
    for (final url in [
      'https://shop.example/a',
      'http://vyorld.com/a',
      'https://vyorld.com:9000/a',
    ]) {
      expect(community.access.headers(Uri.parse(url)), isEmpty);
    }
    await expectLater(
      community.request('login', {}),
      throwsA(isA<DioException>()),
    );
    expect(community.access.locked.value, isFalse);
  });

  test('public reopening dismisses the gate without a code', () async {
    await community.access.recheck();
    expect(community.access.locked.value, isTrue);
    closed = false;
    await community.access.recheck();
    expect(community.access.locked.value, isFalse);
  });
}
