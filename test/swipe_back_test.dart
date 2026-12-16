import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vy_mobile/core/routing/swipe_back.dart';
import 'package:vy_mobile/features/community/ui.dart';

void main() {
  testWidgets('iOS swipe tracks the finger, cancels and respects photos', (
    tester,
  ) async {
    final navigator = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(platform: TargetPlatform.iOS),
        navigatorKey: navigator,
        home: const Scaffold(body: Text('Home')),
      ),
    );
    var photo = 0;
    navigator.currentState!.push(
      MaterialPageRoute<void>(
        builder: (_) => SwipeBack(
          child: Scaffold(
            body: Column(
              children: [
                Expanded(
                  child: Gallery(const ['', ''], onPage: (i) => photo = i),
                ),
                const Expanded(child: Center(child: Text('Detail'))),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final drag = await tester.startGesture(const Offset(260, 440));
    await drag.moveBy(const Offset(140, 0));
    await tester.pump();
    expect(tester.getCenter(find.text('Detail')).dx, closeTo(540, 2));
    await drag.cancel();
    await tester.pumpAndSettle();
    expect(tester.getCenter(find.text('Detail')).dx, 400);
    await tester.drag(find.byType(Gallery), const Offset(-520, 0));
    await tester.pumpAndSettle();
    expect(photo, 1);
    await tester.drag(find.byType(Gallery), const Offset(520, 0));
    await tester.pumpAndSettle();
    expect(photo, 0);
    expect(find.text('Detail'), findsOneWidget);
    await tester.dragFrom(const Offset(180, 130), const Offset(510, 0));
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
    expect(navigator.currentState!.userGestureInProgress, isFalse);
  });
}
