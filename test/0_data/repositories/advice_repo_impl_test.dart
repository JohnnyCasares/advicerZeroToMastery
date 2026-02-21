import 'dart:io';

import 'package:advicer/0_data/datasources/advice_remote_datasource.dart';
import 'package:advicer/0_data/exceptions/exceptions.dart';
import 'package:advicer/0_data/models/advice_model.dart';
import 'package:advicer/0_data/repositories/advice_repo_impl.dart';
import 'package:advicer/1_domain/failures/failures.dart';
import 'package:dartz/dartz.dart';
import 'package:test/test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'advice_repo_impl_test.mocks.dart';

@GenerateNiceMocks([MockSpec<AdviceRemoteDatasourceImpl>()])
void main() {
  group('AdviceRepoImplementation', () {
    late MockAdviceRemoteDatasourceImpl mockAdviceRemoteDataSource;
    late AdviceRepoImpl adviceRepoImplUnderTest;
    setUp(() {
      mockAdviceRemoteDataSource = MockAdviceRemoteDatasourceImpl();
      adviceRepoImplUnderTest = AdviceRepoImpl(
        adviceRemoteDatasource: mockAdviceRemoteDataSource,
      );
    });
    group('should return AdviceEntity', () {
      test('when AdviceRemoteDatasource returns an AdviceModel', () async {
        final adviceModelResponse = AdviceModel(advice: 'test', id: 45);
        final adviceModelExpect = AdviceModel(advice: 'test', id: 45);
        when(
          mockAdviceRemoteDataSource.getRandomAdviceFromApi(),
        ).thenAnswer((_) => Future.value(adviceModelResponse));

        final result = await adviceRepoImplUnderTest.getAdviceFromDataSource();

        expect(result.isLeft(), false);
        expect(result.isRight(), true);
        expect(result, Right<Failure, AdviceModel>(adviceModelExpect));
        verify(mockAdviceRemoteDataSource.getRandomAdviceFromApi()).called(1);
        verifyNoMoreInteractions(mockAdviceRemoteDataSource);
      });
    });
  });

  group('should return left with Failure', () {
    late MockAdviceRemoteDatasourceImpl mockAdviceRemoteDataSource;
    late AdviceRepoImpl adviceRepoImplUnderTest;
    setUp(() {
      mockAdviceRemoteDataSource = MockAdviceRemoteDatasourceImpl();
      adviceRepoImplUnderTest = AdviceRepoImpl(
        adviceRemoteDatasource: mockAdviceRemoteDataSource,
      );
    });
    test('a ServerFailuire when a ServerException occurs', () async {
      when(
        mockAdviceRemoteDataSource.getRandomAdviceFromApi(),
      ).thenThrow(ServerException());

      final result = await adviceRepoImplUnderTest.getAdviceFromDataSource();

      expect(result.isLeft(), true);
      expect(result.isRight(), false);
      expect(result, Left<Failure, AdviceModel>(ServerFailure()));
    });

    test(
      'a GeneralFailure on all other exceptions ServerException occurs',
      () async {
        when(
          mockAdviceRemoteDataSource.getRandomAdviceFromApi(),
        ).thenThrow(SocketException('test'));
        final result = await adviceRepoImplUnderTest.getAdviceFromDataSource();

        expect(result.isLeft(), true);
        expect(result.isRight(), false);
        expect(result, Left<Failure, AdviceModel>(GeneralFailure()));
      },
    );
  });
}
