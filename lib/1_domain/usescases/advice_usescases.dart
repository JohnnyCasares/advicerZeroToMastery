import 'package:advicer/0_data/repositories/advice_repo_impl.dart';
import 'package:advicer/1_domain/entities/advice_entity.dart';
import 'package:advicer/1_domain/failures/failures.dart';
import 'package:dartz/dartz.dart';

class AdviceUseCases {
  final adviceRepo = AdviceRepoImpl();

  Future<Either<Failure, AdviceEntity>> getAdvice() async {
    //Call a repository (API, cache) tog et data (or failure)
    //Proceed with business logic (manipulate data)
    return adviceRepo.getAdviceFromDataSource();
    //business logic

    // return right(
    //   AdviceEntity(
    //     advice: 'Positivity is a treasure that enriches your life.',
    //     id: 1,
    //   ),
    // );
    // //call to repo went wrong or logic had an error -> return error
    // // return left(ServerFailure());
  }
}
