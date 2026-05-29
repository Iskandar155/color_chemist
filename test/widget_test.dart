import 'package:color_chemist/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Color mixer displays RGB values and responds to controls',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ColorMixerApp());

    expect(find.text('Color Chemist'), findsOneWidget);
    expect(find.text('#808080'), findsNWidgets(2));
    expect(find.text('R 128'), findsOneWidget);
    expect(find.text('G 128'), findsOneWidget);
    expect(find.text('B 128'), findsOneWidget);

    await tester.ensureVisible(find.widgetWithText(ActionChip, 'Coral'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ActionChip, 'Coral'));
    await tester.pumpAndSettle();

    expect(find.text('#FF6B6B'), findsNWidgets(2));
    expect(find.text('R 255'), findsOneWidget);
    expect(find.text('G 107'), findsOneWidget);
    expect(find.text('B 107'), findsOneWidget);
  });
}
