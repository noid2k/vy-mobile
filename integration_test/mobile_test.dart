import 'package:flutter/widgets.dart' show RawImage;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:vy_mobile/main.dart' as app;
import 'package:vy_mobile/features/community/ui.dart';
import 'package:vy_mobile/features/community/boards.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('browse the public storefront without an account', (
    tester,
  ) async {
    await app.main();
    await tester.pump();
    await binding.convertFlutterSurfaceToImage();
    Future<void> snap(String name) async {
      await tester.pumpAndSettle(
        const Duration(milliseconds: 200),
        EnginePhase.sendSemanticsUpdate,
        const Duration(seconds: 35),
      );
      if (['home', 'catalog', 'product', 'feed', 'board'].contains(name)) {
        final expected = name == 'home'
            ? 3
            : name == 'catalog'
            ? 4
            : 1;
        final deadline = DateTime.now().add(const Duration(seconds: 18));
        while (DateTime.now().isBefore(deadline) &&
            tester
                    .widgetList<RawImage>(find.byType(RawImage))
                    .where((e) => e.image != null)
                    .length <
                expected) {
          await tester.pump(const Duration(milliseconds: 350));
        }
      }
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump();
      await binding.takeScreenshot(name);
    }

    Future<void> tab(String label) async {
      await tester.tap(find.text(label).hitTestable().first);
      await tester.pump();
    }

    await snap('home');
    expect(find.byType(Stars), findsWidgets);
    await tester.tapAt(tester.getCenter(find.byType(Stars).first));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(BoardCover).hitTestable().first);
    await tester.pump();
    await snap('board');
    await tester.tap(find.byTooltip('Назад'));
    await tester.pumpAndSettle();
    await tab('Поиск');
    await snap('catalog');
    expect(find.byType(ProductTile), findsWidgets);
    await tester.tap(find.text('FILTER'));
    await tester.pump();
    await snap('filters');
    await tester.tap(find.text('CLOSE'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ProductTile).first);
    await tester.pump();
    await snap('product');
    await tester.tap(find.byTooltip('Назад'));
    await tester.pumpAndSettle();
    await tab('Поток');
    await snap('feed');
    expect(find.byType(Gallery), findsWidgets);
    await tester.drag(find.byType(Gallery).first, const Offset(0, -510));
    await tester.pumpAndSettle();
    await tab('Профиль');
    await snap('profile');
    expect(find.text('Вход'), findsOneWidget);
  });
}
