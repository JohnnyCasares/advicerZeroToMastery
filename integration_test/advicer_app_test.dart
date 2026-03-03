import 'package:advicer/2_application/pages/advice/widgets/advice_field.dart';
import 'package:advicer/2_application/pages/advice/widgets/custom_button.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:advicer/main.dart' as app;

void main() async {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('End-to-end test', () {
    testWidgets('tap on custom button, verify advice will be loaded', (
      widgetTester,
    ) async {
      app.main();
      await widgetTester.pumpAndSettle();
      //verify that no advice has been loaded
      expect(find.text('Your advice is waiting for you'), findsOneWidget);

      //find custom button
      final customButtonFinder = find.byType(CustomButton);

      //emulate tap on the custom button
      await widgetTester.tap(customButtonFinder);

      //trigger a frame and wait until settled
      await widgetTester.pumpAndSettle();

      //verify that ana dvice was loaded
      expect(find.byType(AdviceField), findsOneWidget);
      // expect(find.textContaining('" '), findsOneWidget);
      // expect(find.textContaining(' "'), findsOneWidget);
    });
  });
}
