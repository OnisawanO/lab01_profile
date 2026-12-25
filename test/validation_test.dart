import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/validators.dart';
import 'package:quiz_w6_reading_log/screens/add_screen.dart';
import 'package:flutter/material.dart';
import 'package:quiz_w6_reading_log/config.dart';

void main() {
  test('validation checks trimmed boundaries', () {
    expect(validateTitle('  ab  '), isNotNull);
    expect(validateTitle('  abc  '), isNull);
    for (final value in ['', '0', '${maxPages + 1}', '1.5', 'abc']) {
      expect(validatePages(value), isNotNull);
    }
    expect(validatePages('1'), isNull);
    expect(validatePages('$maxPages'), isNull);
  });

  testWidgets('invalid form shows both errors', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: AddScreen()));
    await tester.tap(find.text('บันทึก'));
    await tester.pumpAndSettle();
    expect(find.text('กรุณากรอกชื่อหนังสือ'), findsOneWidget);
    expect(find.text('กรอกจำนวนเต็มระหว่าง 1 ถึง $maxPages'), findsOneWidget);
  });
}
