import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vy_mobile/core/theme/app_theme.dart';
import 'package:vy_mobile/features/community/boards.dart';
import 'package:vy_mobile/features/community/ui.dart';

void main() {
  testWidgets(
    'category weight and wrapping stay consistent with iOS Bold Text',
    (tester) async {
      String? regular;
      for (final bold in [false, true]) {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: MediaQuery(
                data: MediaQueryData(
                  boldText: bold,
                  textScaler: TextScaler.linear(1.1),
                ),
                child: const SizedBox.square(
                  dimension: 185,
                  child: BoardCover({
                    'kind': 'editorial',
                    'title': 'После смены',
                    'itemTypes': ['Bags', 'Boots', 'Furniture', 'Jackets'],
                  }),
                ),
              ),
            ),
          ),
        );
        final categories = find.textContaining('BAGS');
        final title = tester.renderObject<RenderParagraph>(
          find.text('ПОСЛЕ СМЕНЫ'),
        );
        final types = tester.renderObject<RenderParagraph>(categories);
        expect(title.text.style!.fontWeight, FontWeight.w700);
        expect(types.text.style!.fontWeight, FontWeight.w400);
        expect(types.textScaler.scale(14), closeTo(15.4, .001));
        regular ??= types.text.toPlainText();
        expect(types.text.toPlainText(), regular);
        expect(
          MediaQuery.boldTextOf(tester.element(find.text('ПОСЛЕ СМЕНЫ'))),
          bold,
        );
      }
    },
  );

  testWidgets('cover hierarchy follows mobile web in carousel and directory', (
    tester,
  ) async {
    const data = <String, dynamic>{
      'id': 9,
      'kind': 'editorial',
      'title': 'Последний поезд',
      'itemTypes': ['Bags', ' Boots'],
      'season': 'Зима 2026/27',
      'itemCount': 8,
      'hearts': 0,
    };
    for (final featured in [true, false]) {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: SizedBox.square(
                dimension: featured ? 360 : 185,
                child: BoardCover(
                  data,
                  featured: featured,
                  showSeason: featured,
                ),
              ),
            ),
          ),
        ),
      );
      final tile = tester.getRect(find.byType(BoardCover));
      final title = find.text('ПОСЛЕДНИЙ ПОЕЗД');
      final types = find.text('BAGS, BOOTS');
      final author = find.text(featured ? 'VY · ЗИМА 2026/27' : 'VY');
      expect(tester.getTopLeft(title), tile.topLeft + const Offset(6, 1));
      expect(
        tester.getTopLeft(types).dy,
        greaterThan(tester.getBottomLeft(title).dy),
      );
      expect(tester.getBottomLeft(author).dy, closeTo(tile.bottom - 1, .1));
      expect(
        tester.getBottomRight(find.text(' 0')).dx,
        closeTo(tile.right - 6, .1),
      );
      for (final label in [title, types, author]) {
        final style = tester.widget<Text>(label).style!;
        expect(style.fontFamily, 'ArialNarrow');
        expect(style.fontSize, 14);
        expect(style.height, 1.2);
        expect(
          style.fontWeight,
          label == title ? FontWeight.bold : FontWeight.normal,
        );
      }
      expect(find.textContaining('ВЕЩЕЙ'), findsNothing);
    }
  });

  testWidgets('a single line mark covers its last word at natural width', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final loader = FontLoader('Wremena')
        ..addFont(rootBundle.load('assets/fonts/Wremena Regular.otf'));
      await loader.load();
    });
    for (final scale in [1.0, 1.05, 1.1]) {
      for (final title in ['Последний поезд', 'После смены']) {
        final key = GlobalKey();
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.lightTheme,
            home: Scaffold(
              body: Center(
                child: SizedBox(
                  width: 350,
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: RepaintBoundary(
                      key: key,
                      child: VyMark(
                        title,
                        background: silver,
                        padding: const EdgeInsets.fromLTRB(6, 3, 10, 4),
                        style: serif.copyWith(fontSize: 37 * scale),
                        lines: 3,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        final boundary =
            key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        expect(boundary.size.height, lessThan(56));
        await tester.runAsync(() async {
          final image = await boundary.toImage(pixelRatio: 2);
          final pixels = (await image.toByteData(
            format: ui.ImageByteFormat.rawRgba,
          ))!;
          expect(
            pixels.getUint8(
              ((image.height ~/ 2) * image.width + image.width - 6) * 4 + 3,
            ),
            255,
            reason: title,
          );
          image.dispose();
        });
      }
    }
  });
}
