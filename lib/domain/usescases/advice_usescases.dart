import 'package:advicer/domain/entities/advice_entity.dart';
import 'package:advicer/domain/failures/failures.dart';
import 'package:dartz/dartz.dart';

class AdviceUseCases {
  Future<Either<Failure, AdviceEntity>> getAdvice() async {
    //Call a repository (API, cache) tog et data (or failure)
    //Proceed with business logic (manipulate data)

    await Future.delayed(Duration(seconds: 3), () {});
    return right(
      AdviceEntity(
        advice: 'Positivity is a treasure that enriches your life.',
        id: 1,
      ),
    );
    //call to repo went wrong or logic had an error -> return error
    // return left(ServerFailure());
  }
}
