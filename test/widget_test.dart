import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:untitled1/main.dart';

void main() {
  for (final example in {'7 + 5 =': '12', '8 ÷ 0 =': 'Error', '2 . 5 × 5 =': '12.5'}.entries) {
    testWidgets('Calculator evaluates ${example.key}', (tester) async {
      tester.view.physicalSize = const Size(1000, 1200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(const CalculatorApp());
      for (final key in example.key.split(' ')) {
        await tester.tap(find.widgetWithText(ElevatedButton, key));
        await tester.pumpAndSettle();
      }
      expect(find.text(example.value), findsOneWidget);
    });
  }
}
