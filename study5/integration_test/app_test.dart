import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:daily_tarot_app/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('tapping + adds 1', (tester) async {
    await tester.pumpWidget(const MyApp());   // 1. open the app

    expect(find.text('0'), findsOneWidget);   // 2. check it starts at 0

    await tester.tap(find.byKey(const Key('plusButton')));  // 3. tap +
    await tester.pumpAndSettle();             // 4. wait for the screen to update

    expect(find.text('1'), findsOneWidget);   // 5. check it now shows 1
  });
}