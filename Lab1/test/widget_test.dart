import 'package:flutter_test/flutter_test.dart';

import 'package:lab_1/main.dart';

void main() {
  testWidgets('Home screen shows title and total', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Распоред за испити - 221555'), findsOneWidget);
    expect(find.text('Вкупно: 11 испити'), findsOneWidget);
  });
}
