import 'package:advicer/1_domain/entities/advice_entity.dart';
import 'package:advicer/1_domain/failures/failures.dart';
import 'package:advicer/1_domain/usescases/advice_usescases.dart';
import 'package:advicer/2_application/pages/advice/cubit/advicer_cubit.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class MockAdviceUseCases extends Mock implements AdviceUseCases {}

void main() {
  // late MockAdviceUseCases mockAdviceUseCases;

  group('AdvicerCubit', () {
    group('should emit', () {
      MockAdviceUseCases mockAdviceUsesCases = MockAdviceUseCases();
      blocTest(
        'nothing when no event is added',
        build: () => AdvicerCubit(adviceUseCases: mockAdviceUsesCases),
        expect: () => <AdvicerState>[],
      );

      blocTest(
        '[AdvicerStateLoading, AdvicerStateLoaded] when adviceRequested() is called',
        setUp: () => when(() => mockAdviceUsesCases.getAdvice()).thenAnswer(
          (invocation) => Future.value(
            Right<Failure, AdviceEntity>(
              AdviceEntity(advice: 'advice test', id: 1),
            ),
          ),
        ),
        build: () => AdvicerCubit(adviceUseCases: mockAdviceUsesCases),
        act: (cubit) => cubit.adviceRequested(),
        expect: () => <AdvicerState>[
          AdvicerStateLoading(),
          AdvicerStateLoaded(advice: 'advice test'),
        ],
      );

      blocTest(
        '[AdvicerStateLoading, ServerFailure] when adviceRequested() is called',
        setUp: () => when(() => mockAdviceUsesCases.getAdvice()).thenAnswer(
          (invocation) =>
              Future.value(Left<Failure, AdviceEntity>(ServerFailure())),
        ),
        build: () => AdvicerCubit(adviceUseCases: mockAdviceUsesCases),
        act: (cubit) => cubit.adviceRequested(),
        expect: () => <AdvicerState>[
          AdvicerStateLoading(),
          AdvicerStateError(message: serverFailureMessage),
        ],
      );

      blocTest(
        '[AdvicerStateLoading, CacheFailure] when adviceRequested() is called',
        setUp: () => when(() => mockAdviceUsesCases.getAdvice()).thenAnswer(
          (invocation) =>
              Future.value(Left<Failure, AdviceEntity>(CacheFailure())),
        ),
        build: () => AdvicerCubit(adviceUseCases: mockAdviceUsesCases),
        act: (cubit) => cubit.adviceRequested(),
        expect: () => <AdvicerState>[
          AdvicerStateLoading(),
          AdvicerStateError(message: cacheFailureMessage),
        ],
      );

      blocTest(
        '[AdvicerStateLoading, GeneralFailure] when adviceRequested() is called',
        setUp: () => when(() => mockAdviceUsesCases.getAdvice()).thenAnswer(
          (invocation) =>
              Future.value(Left<Failure, AdviceEntity>(GeneralFailure())),
        ),
        build: () => AdvicerCubit(adviceUseCases: mockAdviceUsesCases),
        act: (cubit) => cubit.adviceRequested(),
        expect: () => <AdvicerState>[
          AdvicerStateLoading(),
          AdvicerStateError(message: generalFailureMessage),
        ],
      );
    });
  });
}
