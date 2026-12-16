import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/foundation.dart'
    show debugDefaultTargetPlatformOverride;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vy_mobile/app.dart';
import 'package:vy_mobile/core/di/injection.dart';
import 'package:vy_mobile/core/routing/app_router.dart';
import 'package:vy_mobile/features/community/ui.dart';
import 'package:vy_mobile/features/home/presentation/widgets/dashed_border.dart';
import 'package:vy_mobile/features/store/presentation/pages/product_detail_page.dart';
import 'package:vy_mobile/features/store/presentation/pages/catalog_filter.dart';

void main() {
  Completer<Json>? pendingBoards;
  final calls = <RequestOptions>[];
  final item = <String, dynamic>{
    'id': 11,
    'name': 'Bela',
    'type': 'Trousers',
    'price': 1215,
    'brand': {'name': 'Rick Owens', 'id': 5},
    'images': [],
  };
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    calls.clear();
    pendingBoards = null;
    final savedItems = <int>{};
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) async {
          calls.add(request);
          final signed = request.headers['Authorization'] != null;
          if (signed &&
              request.path == 'signals' &&
              request.data['kind'] == 'like') {
            final id = request.data['id'] as int;
            if (request.data['active'] == true) {
              savedItems.add(id);
            } else {
              savedItems.remove(id);
            }
          }
          final Json result = switch (request.path.split('?').first) {
            final path when path.endsWith('/items/11') => {
              ...item,
              'sizing': 'S, M, M',
              'description': 'Выбор редакции VY · Rick Owens',
              'details': 'Состав — 100% хлопок',
              'designers': [item['brand']],
              'source': {
                'link': 'https://example.com/bela',
                'vendor': 'Studio',
              },
            },
            'boards/editorial/9' => {'title': 'Последний поезд', 'hearts': 0},
            'related/11' => {
              'collections': [
                {'id': 9, 'name': 'Последний поезд'},
              ],
            },
            'home' => {
              'sections': [
                {
                  'type': 'designers',
                  'id': 2,
                  'data': {
                    'items': [
                      {'id': 5, 'name': 'Rick Owens'},
                    ],
                  },
                },
              ],
            },
            'boards'
                when request.path.contains('scope=mine') &&
                    pendingBoards != null =>
              await pendingBoards!.future,
            'boards' => {'boards': [], 'more': false},
            'catalog' => {
              'total': 1,
              'items': [item],
              'types': ['Trousers'],
            },
            'login' => {'token': 'session'},
            'me' => {
              'profile': signed
                  ? {'username': 'viewer', 'role': 'spectator'}
                  : null,
            },
            'feed' => {
              'authenticated': signed,
              'items': [item],
              'liked': signed ? savedItems.toList() : <int>[],
              'following': <int>[],
              'more': false,
            },
            _ => {'ok': true},
          };
          handler.resolve(
            Response<Json>(
              requestOptions: request,
              data: result,
              statusCode: 200,
            ),
          );
        },
      ),
    );
    community = CommunityApi(client: dio);
  });
  Future<void> start(WidgetTester tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await configureDependencies();
    addTearDown(() async {
      getIt<AppRouter>().router.dispose();
      await getIt.reset();
    });
    await tester.pumpWidget(const VyApp());
    await tester.pumpAndSettle();
  }

  testWidgets('bottom navigation icons share a baseline and open their tabs', (
    tester,
  ) async {
    await start(tester);
    double? baseline;
    for (final (label, path) in const [
      ('Главная', '/explore'),
      ('Поток', '/feed'),
      ('Поиск', '/search'),
      ('Профиль', '/account'),
    ]) {
      final tab = find
          .ancestor(of: find.text(label), matching: find.byType(VyPress))
          .first;
      final icon = find.descendant(of: tab, matching: find.byType(SvgPicture));
      expect(tester.getSize(icon), const Size.square(24));
      baseline ??= tester.getBottomLeft(icon).dy;
      expect(tester.getBottomLeft(icon).dy, baseline);
      await tester.tap(icon);
      await tester.pumpAndSettle();
      expect(getIt<AppRouter>().router.state.uri.path, path);
    }
  });

  testWidgets(
    'a press moves the product frame and cancelling restores the card',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MediaQuery(
              data: const MediaQueryData(boldText: true),
              child: Center(
                child: SizedBox(width: 156, child: ProductTile(item)),
              ),
            ),
          ),
        ),
      );
      expect(
        find.descendant(
          of: find.byType(VyFrame),
          matching: find.text('RICK OWENS'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(of: find.byType(VyFrame), matching: find.text('BELA')),
        findsNothing,
      );
      for (final (label, weight) in [
        ('RICK OWENS', FontWeight.w700),
        ('BELA', FontWeight.w400),
      ]) {
        final style = tester
            .renderObject<RenderParagraph>(find.text(label))
            .text
            .style!;
        expect(style.fontWeight, weight);
        expect(style.fontSize, 14);
      }
      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(ProductTile)),
      );
      await tester.pump();
      final border = tester
          .widgetList<CustomPaint>(find.byType(CustomPaint))
          .map((p) => p.foregroundPainter)
          .whereType<DashedBorderPainter>()
          .single;
      expect(border.color, red);
      await tester.pump(const Duration(milliseconds: 250));
      expect(border.phase!.value, greaterThan(0));
      await gesture.cancel();
      await tester.pumpAndSettle();
      expect(tester.widget<VyFrame>(find.byType(VyFrame)).highlighted, isFalse);
    },
  );

  testWidgets('carousel cross advances and stars select the requested photo', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: Gallery(['', '', '']))),
    );
    final center = tester.getCenter(find.byType(Stars));
    await tester.tapAt(center);
    await tester.pumpAndSettle();
    expect(tester.widget<Stars>(find.byType(Stars)).index, 1);
    await tester.tapAt(center + const Offset(-23, 14));
    await tester.pumpAndSettle();
    expect(tester.widget<Stars>(find.byType(Stars)).index, 2);
    await tester.tapAt(center);
    await tester.pumpAndSettle();
    expect(tester.widget<Stars>(find.byType(Stars)).index, 0);
  });

  testWidgets(
    'guest can browse but saving opens sign in, catalog state is preserved',
    (tester) async {
      await start(tester);
      for (final label in ['Главная', 'Поток', 'Поиск', 'Профиль']) {
        expect(find.text(label), findsOneWidget);
      }
      await tester.tap(find.text('Поиск'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Bela');
      await tester.pump(const Duration(milliseconds: 330));
      await tester.pumpAndSettle();
      expect(calls.last.data['search'], 'Bela');
      await tester.tap(find.text('FILTER'));
      await tester.pumpAndSettle();
      expect(find.text('[B]_CLOTHES'), findsOneWidget);
      await tester.tap(find.text('TROUSERS'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('APPLY FILTER'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('APPLY FILTER'));
      await tester.pumpAndSettle();
      expect(calls.last.data['types'], ['Trousers']);
      await tester.tap(find.byTooltip('В избранное'));
      await tester.pumpAndSettle();
      expect(find.text('Вход'), findsOneWidget);
      expect(calls.any((r) => r.path == 'signals'), isFalse);
      await tester.tap(find.byTooltip('Назад'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Поток'));
      await tester.pumpAndSettle();
      expect(calls.last.data['size'], 3);
      expect(find.byTooltip('Обновить поток'), findsNothing);
      expect(find.byTooltip('Избранное'), findsNothing);
      expect(find.byTooltip('В избранное'), findsOneWidget);
      expect(find.byTooltip('В подборку'), findsOneWidget);
      expect(find.text('НЕ МОЁ'), findsOneWidget);
      final batchCount = calls.where((c) => c.path == 'feed').length;
      await tester.tap(find.text('ДЛЯ ВАС'));
      await tester.pumpAndSettle();
      expect(calls.where((c) => c.path == 'feed').length, batchCount + 1);
      await tester.tap(find.text('Поиск'));
      await tester.pumpAndSettle();
      expect(find.text('FILTER'), findsOneWidget);
    },
  );
  testWidgets(
    'filter is closed by default, close cancels, apply commits and reset clears',
    (tester) async {
      await start(tester);
      Future<void> tap(String label) async {
        final target = find.text(label);
        await tester.ensureVisible(target);
        await tester.pumpAndSettle();
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      await tap('Поиск');
      expect(find.text('Сначала новые'), findsNothing);
      expect(find.byType(PopupMenuButton<String>), findsNothing);
      expect(find.byType(TextField), findsOneWidget);
      final searchHint = tester.getCenter(find.text('ПОИСК'));
      final header = tester.getCenter(find.byType(Header));
      expect(searchHint.dy, closeTo(header.dy, 2));
      expect(calls.last.data['sort'], isNull);
      final strip = find.descendant(
        of: find.byType(FilterStrip),
        matching: find.byType(Container),
      );
      expect(tester.widget<Container>(strip).color, Colors.black);
      await tap('FILTER');
      expect(tester.widget<Container>(strip.first).color, red);
      await tap('TROUSERS');
      expect(calls.last.data['types'], isNull);
      await tap('CLOSE');
      await tap('FILTER');
      await tap('TROUSERS');
      await tap('APPLY FILTER');
      expect(calls.last.data['types'], ['Trousers']);
      await tap('FILTER');
      await tap('RESET ×');
      await tap('APPLY FILTER');
      expect(calls.last.data['types'], isNull);
    },
  );

  testWidgets(
    'catalog prevents invalid price requests and accepts decimal commas',
    (tester) async {
      await start(tester);
      await tester.tap(find.text('Поиск'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('FILTER'));
      await tester.pumpAndSettle();
      final lower = find.byKey(const ValueKey('LOWEST PRICE'));
      final upper = find.byKey(const ValueKey('HIGHEST PRICE'));
      await tester.ensureVisible(lower);
      await tester.pumpAndSettle();
      await tester.enterText(lower, '10,50');
      await tester.enterText(upper, '1');
      await tester.pump(const Duration(milliseconds: 350));
      expect(find.text('Минимальная цена выше максимальной'), findsOneWidget);
      expect(calls.last.data['max'], isNull);
      await tester.enterText(upper, '20');
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('APPLY FILTER'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('APPLY FILTER'));
      await tester.pumpAndSettle();
      expect(calls.last.data['min'], 10.5);
      expect(calls.last.data['max'], 20);
    },
  );

  testWidgets(
    'personal library is primary after login, brand application is secondary',
    (tester) async {
      await start(tester);
      await tester.tap(find.text('Профиль'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byType(TextFormField).first,
        'viewer@example.com',
      );
      await tester.enterText(find.byType(TextFormField).last, 'dummyPass');
      await tester.ensureVisible(find.text('ВОЙТИ'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('ВОЙТИ'));
      await tester.pumpAndSettle();
      expect(find.text('viewer'), findsOneWidget);
      expect(find.text('ИЗБРАННОЕ'), findsOneWidget);
      expect(find.text('ОТПРАВИТЬ ЗАЯВКУ'), findsNothing);
      await tester.tap(find.text('Заявка на создание бренда'));
      await tester.pumpAndSettle();
      expect(find.text('Создать бренд'), findsOneWidget);
    },
  );
  test(
    'account signals are shared across screens and cleared on logout',
    () async {
      await community.request('login', {});
      await community.toggle('like', 11);
      await community.toggle('follow', 5);
      expect(community.liked, {11});
      expect(community.following, {5});
      await community.request('logout', {});
      expect(community.liked, isEmpty);
      expect(community.following, isEmpty);
    },
  );
  testWidgets(
    'empty picker stays level after loading and clears the keyboard',
    (tester) async {
      FlutterSecureStorage.setMockInitialValues({'vySession': 'session'});
      await start(tester);
      await tester.tap(find.text('Поток'));
      await tester.pumpAndSettle();
      pendingBoards = Completer<Json>();
      await tester.tap(find.byTooltip('В подборку'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      final sheet = find.byType(BottomSheet);
      final top = tester.getTopLeft(sheet).dy;
      pendingBoards!.complete({'boards': []});
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(sheet).dy, top);
      await tester.tap(find.byType(TextField));
      addTearDown(tester.view.resetViewInsets);
      tester.view.viewInsets = const FakeViewPadding(bottom: 280);
      await tester.pumpAndSettle();
      expect(
        tester.getBottomLeft(find.byType(TextField)).dy,
        lessThanOrEqualTo(360),
      );
      tester.view.resetViewInsets();
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(sheet).dy, top);
    },
  );

  testWidgets(
    'feed picker opens at compact height and keeps its list during refresh',
    (tester) async {
      FlutterSecureStorage.setMockInitialValues({'vySession': 'session'});
      await start(tester);
      await tester.tap(find.text('Поток'));
      await tester.pumpAndSettle();
      pendingBoards = Completer<Json>();
      await tester.tap(find.byTooltip('В подборку'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      double height() => tester.getSize(find.byType(BottomSheet)).height;
      final loading = height();
      expect(loading, lessThan(180));
      final data = {
        'boards': [
          {'id': 42, 'title': 'Лето', 'itemIds': <int>[]},
          {'id': 43, 'title': 'Зима', 'itemIds': <int>[]},
        ],
      };
      pendingBoards!.complete(data);
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 90));
      final midway = height();
      await tester.pumpAndSettle();
      final loaded = height();
      expect(midway, greaterThan(loading));
      expect(midway, lessThan(loaded));
      pendingBoards = Completer<Json>();
      await tester.tap(find.text('Лето'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(height(), loaded);
      expect(find.text('Зима'), findsOneWidget);
      pendingBoards!.complete(data);
      await tester.pumpAndSettle();
      expect(height(), loaded);
      await tester.tap(find.text('Готово'));
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'the heart toggles favorites and the plus opens the board picker',
    (tester) async {
      FlutterSecureStorage.setMockInitialValues({'vySession': 'session'});
      await start(tester);
      await tester.tap(find.text('Поток'));
      await tester.pumpAndSettle();
      expect(find.byIcon(CupertinoIcons.heart), findsOneWidget);
      expect(find.text('+'), findsOneWidget);
      await tester.tap(find.byIcon(CupertinoIcons.heart));
      await tester.pumpAndSettle();
      expect(find.byIcon(CupertinoIcons.heart_fill), findsOneWidget);
      expect(community.liked, {11});
      expect(find.text('+'), findsOneWidget);
      await tester.tap(find.byIcon(CupertinoIcons.heart_fill));
      await tester.pumpAndSettle();
      expect(community.liked, isEmpty);
      await tester.tap(find.text('+'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Детали');
      await tester.tap(find.byTooltip('Создать и добавить'));
      await tester.pumpAndSettle();
      final create = calls.singleWhere(
        (r) => r.path == 'boards' && r.method == 'POST',
      );
      expect(create.data, {'itemId': 11, 'title': 'Детали'});
      expect(create.headers['Authorization'], 'Bearer session');
      expect(boardUrl({'kind': 'community', 'id': 1}), '/board/1');
      expect(boardUrl({'kind': 'editorial', 'id': 1}), '/selection/1');
    },
  );
  testWidgets(
    'showcase keeps sizes, source and social actions without a cart',
    (tester) async {
      await start(tester);
      expect(find.byTooltip('Корзина'), findsNothing);
      expect(find.byTooltip('Избранное'), findsOneWidget);
      await tester.tap(find.text('Поиск'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(ProductTile).first);
      await tester.pumpAndSettle();
      expect(find.byType(ProductDetailPage), findsOneWidget);
      expect(find.byIcon(CupertinoIcons.heart), findsOneWidget);
      expect(find.text('+'), findsOneWidget);
      expect(find.byTooltip('Корзина'), findsNothing);
      expect(find.byTooltip('В избранное'), findsOneWidget);
      expect(find.byTooltip('В подборку'), findsOneWidget);
      expect(find.text('Выберите размер'), findsNothing);
      expect(find.text('В КОРЗИНУ'), findsNothing);
      expect(find.textContaining('Выбор редакции'), findsNothing);
      expect(find.text('Состав — 100% хлопок'), findsOneWidget);
      expect(find.text('+ ПОДПИСАТЬСЯ'), findsNothing);
      expect(find.text('РАЗМЕРЫ'), findsOneWidget);
      expect(find.text('S'), findsOneWidget);
      expect(find.text('M'), findsOneWidget);
      expect(
        find.widgetWithText(TextButton, 'ПЕРЕЙТИ В STUDIO'),
        findsOneWidget,
      );
      final cover = find.text('ПОСЛЕДНИЙ ПОЕЗД');
      await tester.drag(find.byType(Gallery).first, const Offset(0, -370));
      await tester.pumpAndSettle();
      await tester.ensureVisible(cover);
      await tester.pumpAndSettle();
      expect(find.text('В ПОДБОРКАХ'), findsOneWidget);
      await tester.tap(cover);
      await tester.pumpAndSettle();
      expect(getIt<AppRouter>().router.state.uri.path, '/selection/9');
    },
  );
  testWidgets('a quick iOS swipe returns to the search tab', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    try {
      await start(tester);
      await tester.tap(find.text('Поиск'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(ProductTile).first);
      await tester.pumpAndSettle();
      expect(find.byType(ProductDetailPage), findsOneWidget);
      await tester.flingFrom(const Offset(140, 230), const Offset(110, 0), 950);
      await tester.pumpAndSettle();
      expect(find.byType(ProductDetailPage), findsNothing);
      expect(find.byType(ProductTile), findsWidgets);
      expect(getIt<AppRouter>().router.state.uri.path, '/search');
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });
  test('long feeds keep the request within API bounds', () {
    final result = feedWindow(List.generate(551, (i) => i + 1));
    expect(result['exclude'].length, 400);
    expect(result['before'], 401);
  });
}
