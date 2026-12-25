import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/main.dart';

void main() {
  testWidgets('Add saves valid data and Back does not add', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const ReadingLogApp());
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    final title = List.filled(70, 'ก').join();
    await tester.enterText(find.byType(TextFormField).first, title);
    await tester.enterText(find.byType(TextFormField).last, '12');
    await tester.tap(find.text('บันทึก'));
    await tester.pumpAndSettle();
    expect(find.text(title), findsOneWidget);
    expect(find.text('12'), findsOneWidget);
    expect(find.text('อ่านจบ 0/1 เล่ม'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text(title));
    await tester.pumpAndSettle();
    expect(find.text('12 หน้า'), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('อ่านจบ 0/1 เล่ม'), findsOneWidget);
    expect(find.byIcon(Icons.menu_book), findsOneWidget);

    await tester.tap(find.text(title));
    await tester.pumpAndSettle();
    await tester.tap(find.text('อ่านจบแล้ว'));
    await tester.pumpAndSettle();
    expect(find.text('อ่านจบ 1/1 เล่ม'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    final bookTitle = tester.widget<Text>(find.text(title));
    expect(bookTitle.style?.decoration, TextDecoration.lineThrough);
  });
}
