import 'package:advicer/2_application/pages/advice/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

abstract class OnCustomButtonTap {
  void call();
}

class MockOnCustomButtonTap extends Mock implements OnCustomButtonTap {}

void main() {
  Widget widgetUnderTest({Function()? callback}) {
    return MaterialApp(
      home: Scaffold(body: CustomButton(onTap: callback)),
    );
  }

  group('CustomButton', () {
    group('is rendered correctly', () {
      testWidgets('and has all parts that it needs', (widgetTester) async {
        await widgetTester.pumpWidget(widgetUnderTest());

        final buttonLabelFinder = find.text('Get Advice');
        expect(buttonLabelFinder, findsOneWidget);
      });
    });
  });

  group('should handle onTap', () {
    testWidgets('when user presses the button', (widgetTester) async {
      final mockOnCustomButtonTap = MockOnCustomButtonTap();
      await widgetTester.pumpWidget(
        widgetUnderTest(callback: mockOnCustomButtonTap.call),
      );
      final buttonFinder = find.byType(CustomButton);
      await widgetTester.tap(buttonFinder);
      await widgetTester.pump();
      verify(mockOnCustomButtonTap()).called(1);
    });
  });
}
