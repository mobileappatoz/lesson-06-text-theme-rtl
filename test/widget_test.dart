import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lesson_06_text_theme_rtl/main.dart';

void main() {
  testWidgets('the app starts in Arabic RTL and reads its styles from the theme',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('عنوان كبير'), findsOneWidget);
    expect(find.text('النصوص والثيم والعربي'), findsOneWidget);
    expect(Directionality.of(tester.element(find.text('عنوان كبير'))),
        TextDirection.rtl);
  });

  testWidgets('switching the language flips the whole UI direction',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('بدّل اللغة'));
    await tester.pumpAndSettle();

    expect(Directionality.of(tester.element(find.text('عنوان كبير'))),
        TextDirection.ltr);
  });
}
