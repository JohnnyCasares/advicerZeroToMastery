import 'package:advicer/2_application/pages/advice/widgets/error_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget widgetUnderTest({required String message}) {
    return MaterialApp(home: ErrorMessage(message: message));
  }

  group('ErrorMessage', () {
    group('is rendered correctly', () {
      testWidgets('when no test is given', (widgetTester) async {
        const text = '';
        await widgetTester.pumpWidget(widgetUnderTest(message: text));
        await widgetTester.pumpAndSettle();
        final errorMessageFinder = find.textContaining(text);
        expect(errorMessageFinder, findsOneWidget);
      });

      testWidgets('when a short text is given', (widgetTester) async {
        const text = 'dfgfdgfdgd';
        await widgetTester.pumpWidget(widgetUnderTest(message: text));
        await widgetTester.pumpAndSettle();
        final errorMessageFinder = find.textContaining(text);
        expect(errorMessageFinder, findsOneWidget);
      });

      testWidgets('when a long text is given', (widgetTester) async {
        const text =
            'sdfsdfsdfsdfsddfsdfsfdsdfsdfsdfsdfsddfsdfsfdsdfsdfsdfsdfsddfsdfsfdsdfsdfsdfsdfsddfsdfsfdsdfsdfsdfsdfsddfsdfsfdsdfsdfsdfsdfsddfsdfsfdsdfsdfsdfsdfsddfsdfsfdsdfsdfsdfsdfsddfsdfsfdsdfsdfsdfsdfsddfsdfsfdsdfsdfsdfsdfsddfsdfsfdsdfsdfsdfsdfsddfsdfsfdsdfsdfsdfsdfsddfsdfsfdsdfsdfsdfsdfsddfsdfsfdsdfsdfsdfsdfsddfsdfsfdsdfsdfsdfsdfsddfsdfsfdsdfsdfsdfsdfsddfsdfsfd';
        await widgetTester.pumpWidget(widgetUnderTest(message: text));
        await widgetTester.pumpAndSettle();
        final errorMessageFinder = find.textContaining(text);
        expect(errorMessageFinder, findsOneWidget);
      });
    });
  });
}
