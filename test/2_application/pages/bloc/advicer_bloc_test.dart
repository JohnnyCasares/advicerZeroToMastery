import 'package:advicer/2_application/pages/advice/bloc/advicer_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:test/test.dart';

void main() {
  group('AdvicerBloc', () {
    group('should emit', () {
      blocTest<AdvicerBloc, AdvicerState>(
        'nothing when no event is added',
        build: () => AdvicerBloc(),
        expect: () => const <AdvicerState>[],
      );

      // blocTest(
      //   '[AdvicerStateLoading, AdvicerStateLoaded] when AdviceRequestedEvent is added',
      //   build: () => AdvicerBloc(),
      //   act: (bloc) => bloc.add(AdviceRequestedEvent()),
      //   wait: Duration(seconds: 4),
      //   expect: () => <AdvicerState>[
      //     AdvicerStateLoading(),
      //     AdvicerStateLoaded(advice: 'Fake advice: borra la cuenta xd'),
      //   ],
      // );

      blocTest(
        '[AdvicerStateLoading, AdvicerStateError] when AdviceRequestedEvent is added',
        build: () => AdvicerBloc(),
        act: (bloc) => bloc.add(AdviceRequestedEvent()),
        wait: Duration(seconds: 4),
        expect: () => <AdvicerState>[
          AdvicerStateLoading(),
          AdvicerStateError(message: 'There was an error getting your advice'),
        ],
      );
    });
  });
}
