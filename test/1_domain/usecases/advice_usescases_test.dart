import 'package:advicer/0_data/exceptions/exceptions.dart';
import 'package:advicer/0_data/repositories/advice_repo_impl.dart';
import 'package:advicer/1_domain/entities/advice_entity.dart';
import 'package:advicer/1_domain/failures/failures.dart';
import 'package:advicer/1_domain/repositories/advice_repo.dart';
import 'package:advicer/1_domain/usescases/advice_usescases.dart';
import 'package:dartz/dartz.dart';
import 'package:test/test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

import 'advice_usescases_test.mocks.dart';

@GenerateNiceMocks([MockSpec<AdviceRepoImpl>()])
void main() {
  group('AdviceUseCases', () {
    late MockAdviceRepoImpl mockAdviceRepoImpl;
    late AdviceUseCases adviceUseCases;

    setUp(() {
      mockAdviceRepoImpl = MockAdviceRepoImpl();
      adviceUseCases = AdviceUseCases(adviceRepo: mockAdviceRepoImpl);
    });
    group('should return right with AdviceEntity', () {
      test('when AdviceRepoImpl return AdviceEntity', () async {
        when(mockAdviceRepoImpl.getAdviceFromDataSource()).thenAnswer(
          (_) => Future.value(Right(AdviceEntity(advice: 'Test', id: 1))),
        );

        final result = await adviceUseCases.getAdvice();

        expect(result.isLeft(), false);
        expect(result.isRight(), true);
        expect(
          result,
          Right<Failure, AdviceEntity>(AdviceEntity(advice: 'Test', id: 1)),
        );
        verify(mockAdviceRepoImpl.getAdviceFromDataSource()).called(1);
        verify(mockAdviceRepoImpl.getAdviceFromDataSource());
        verifyNoMoreInteractions(mockAdviceRepoImpl);
      });
    });

    group('should return left with Failure', () {
      test('when AdviceRepoImpl returns a ServerException', () async {
        when(
          mockAdviceRepoImpl.getAdviceFromDataSource(),
        ).thenAnswer((_) async => Left(ServerFailure()));

        final result = await adviceUseCases.getAdvice();

        expect(result.isLeft(), true);
        expect(result.isRight(), false);
        expect(result, Left<Failure, AdviceEntity>(ServerFailure()));
      });

      test('when AdviceRepoImpl returns a GeneralFailure', () async {
        when(
          mockAdviceRepoImpl.getAdviceFromDataSource(),
        ).thenAnswer((_) async => Left(GeneralFailure()));

        final result = await adviceUseCases.getAdvice();

        expect(result.isLeft(), true);
        expect(result.isRight(), false);
        expect(result, Left<Failure, AdviceEntity>(GeneralFailure()));
      });
    });
  });
}
