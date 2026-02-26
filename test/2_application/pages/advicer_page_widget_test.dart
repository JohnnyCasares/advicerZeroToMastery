import 'package:advicer/2_application/core/services/theme_service.dart';
import 'package:advicer/2_application/pages/advice/advicer_page.dart';
import 'package:advicer/2_application/pages/advice/cubit/advicer_cubit.dart';
import 'package:advicer/2_application/pages/advice/widgets/advice_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:provider/provider.dart';

///MockBloc or MockCubit can be used to create a dumb component fo the actual cubit
class MockAdvicerCubit extends MockCubit<AdvicerState>
    implements AdvicerCubit {}

void main() {
  Widget widgetUnderTest({required AdvicerCubit cubit}) {
    return MaterialApp(
      home: ChangeNotifierProvider(
        create: (context) => ThemeService(),
        child: BlocProvider<AdvicerCubit>(
          create: (context) => cubit,
          child: AdvicerPage(),
        ),
      ),
    );
  }

  group('AdvicerPageWrapped', () {
    late AdvicerCubit mockAdvicerCubit;

    setUp(() {
      mockAdvicerCubit = MockAdvicerCubit();
    });
    group('should be displayed in ViewState', () {
      testWidgets('Initial when cubits Emits AdvicerInitial()', (
        widgetTester,
      ) async {
        ///whenListen is used to test Mock Blocs
        whenListen(
          mockAdvicerCubit,
          Stream.fromIterable([AdvicerInitial()]),
          initialState: AdvicerInitial(),
        );

        await widgetTester.pumpWidget(widgetUnderTest(cubit: mockAdvicerCubit));

        final advicerInitialTextFinder = find.text(
          'Your advice is waiting for you',
        );
        expect(advicerInitialTextFinder, findsOneWidget);
      });

      testWidgets('Loading when cubits Emits AdvicerStateLoading()', (
        widgetTester,
      ) async {
        whenListen(
          mockAdvicerCubit,
          Stream.fromIterable([AdvicerStateLoading()]),
          initialState: AdvicerInitial(),
        );

        await widgetTester.pumpWidget(widgetUnderTest(cubit: mockAdvicerCubit));
        await widgetTester.pump();
        final advicerInitialTextFinder = find.byType(CircularProgressIndicator);
        expect(advicerInitialTextFinder, findsOneWidget);
      });

      testWidgets('AdviceField when cubits Emits AdvicerStateLoaded()', (
        widgetTester,
      ) async {
        whenListen(
          mockAdvicerCubit,
          Stream.fromIterable([AdvicerStateLoaded(advice: '')]),
          initialState: AdvicerInitial(),
        );

        await widgetTester.pumpWidget(widgetUnderTest(cubit: mockAdvicerCubit));
        await widgetTester.pump();
        final advicerInitialTextFinder = find.byType(AdviceField);
        expect(advicerInitialTextFinder, findsOneWidget);
      });

      testWidgets('ErrorMessage when cubits Emits AdvicerStateError()', (
        widgetTester,
      ) async {
        const String eMessage = 'Something went wrong';
        whenListen(
          mockAdvicerCubit,
          Stream.fromIterable([AdvicerStateError(message: eMessage)]),
          initialState: AdvicerInitial(),
        );

        await widgetTester.pumpWidget(widgetUnderTest(cubit: mockAdvicerCubit));
        await widgetTester.pump();
        final advicerInitialTextFinder = find.textContaining(eMessage);
        expect(advicerInitialTextFinder, findsOneWidget);
      });
    });
  });
}
