import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vy_mobile/features/community/ui.dart';

void main() {
  for (final align in [TextAlign.start, TextAlign.center]) {
    testWidgets('mark follows individual lines with $align alignment', (
      tester,
    ) async {
      final key = GlobalKey();
      await tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: RepaintBoundary(
              key: key,
              child: SizedBox(
                width: 132,
                child: VyMark(
                  'ABCDEFGH AB',
                  background: green,
                  lines: 2,
                  align: align,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      expect(boundary.size.height, 32);
      await tester.runAsync(() async {
        final image = await boundary.toImage();
        final pixels = (await image.toByteData(
          format: ui.ImageByteFormat.rawRgba,
        ))!;
        int alpha(int x, int y) =>
            pixels.getUint8((y * image.width + x) * 4 + 3);
        expect(alpha(105, 8), 255);
        expect(alpha(105, 24), 0);
        expect(alpha(10, 24), align == TextAlign.start ? 255 : 0);
        expect(alpha(66, 24), align == TextAlign.center ? 255 : 0);
        image.dispose();
      });
    });
  }
}
