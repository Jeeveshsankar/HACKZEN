import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hackzen/app/app.dart';

void main() {
  testWidgets('App starts smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: HackZenApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byType(HackZenApp), findsOneWidget);
  });
}
