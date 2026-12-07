// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// Estrelio fork: the package reads the theme of a material_ui app.
void main() => defineTests();

void defineTests() {
  group('material_ui theme', () {
    const Color bodyColor = Color(0xFFEEEEEE);
    final ThemeData darkTheme = ThemeData(
      brightness: Brightness.dark,
      textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 17, color: bodyColor)),
    );

    TextStyle? findStyleOf(WidgetTester tester, String text) {
      TextStyle? style;
      for (final RichText richText in tester.widgetList<RichText>(find.byType(RichText))) {
        richText.text.visitChildren((InlineSpan span) {
          if (span is TextSpan && span.text?.trim() == text) {
            style = span.style;
            return false;
          }
          return true;
        });
      }
      return style;
    }

    testWidgets('the default style sheet takes the material_ui theme for unset styles', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: darkTheme,
          home: const MarkdownBody(data: '1. one\n2. two'),
        ),
      );

      final TextStyle? numberStyle = findStyleOf(tester, '1.');
      expect(numberStyle?.color, bodyColor);
      expect(numberStyle?.fontSize, 17);
    });

    testWidgets('fromTheme accepts the material_ui theme', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: darkTheme,
          home: Builder(
            builder: (BuildContext context) =>
                MarkdownBody(data: 'Hello', styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context))),
          ),
        ),
      );

      final TextStyle? paragraphStyle = findStyleOf(tester, 'Hello');
      expect(paragraphStyle?.color, bodyColor);
    });
  });
}
