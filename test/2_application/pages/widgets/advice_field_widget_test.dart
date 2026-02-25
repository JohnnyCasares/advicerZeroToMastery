import 'package:advicer/2_application/pages/advice/widgets/advice_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget widgetUnderTest({required String adviceText}) {
    return MaterialApp(home: AdviceField(advice: adviceText));
  }

  group('AdviceField', () {
    group('should be displayed correctly', () {
      testWidgets('when a short text is given', (widgetTester) async {
        const text = 'J';
        await widgetTester.pumpWidget(widgetUnderTest(adviceText: text));
        await widgetTester
            .pumpAndSettle(); //this is only used when there is no animation

        final adviceFieldFinder = find.textContaining('J');
        expect(adviceFieldFinder, findsOneWidget);
      });

      testWidgets('when a long text is given', (widgetTester) async {
        const text =
            'AdviceField should be displayed correctly when a short text is given [E]Test failed. See exception logs above.The test description was: when a short text is given';
        await widgetTester.pumpWidget(widgetUnderTest(adviceText: text));
        await widgetTester
            .pumpAndSettle(); //this is only used when there is no animation

        final adviceFieldFinder = find.byType(AdviceField);
        expect(adviceFieldFinder, findsOneWidget);
      });

      testWidgets('when no text is given', (widgetTester) async {
        const text = '';
        await widgetTester.pumpWidget(widgetUnderTest(adviceText: text));
        await widgetTester
            .pumpAndSettle(); //this is only used when there is no animation

        final adviceFieldFinder = find.textContaining(
          AdviceField.emptyAdvice,
        ); //the widget will display this becauuse inside it has code that defaults to it when the advice input string was empty
        final adviceText = widgetTester
            .widget<AdviceField>(find.byType(AdviceField))
            .advice; //This is the input string, which is empty
        expect(adviceFieldFinder, findsOneWidget);
        expect(adviceText, '');
      });
    });
  });
}
