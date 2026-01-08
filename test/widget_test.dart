import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:calendar/app.dart';

void main() {
  testWidgets('Calendar app starts', (WidgetTester tester) async {
    // Запуск приложения
    await tester.pumpWidget(const CalendarApp());

    // Проверяем, что заголовок Calendar есть на экране
    expect(find.text('Calendar'), findsOneWidget);

    // Проверяем наличие стрелок переключения месяцев
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    expect(find.byIcon(Icons.arrow_forward), findsOneWidget);
  });
}
