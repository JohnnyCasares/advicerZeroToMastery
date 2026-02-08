import 'package:advicer/1_domain/failures/failures.dart';
import 'package:advicer/1_domain/usescases/advice_usescases.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'advicer_state.dart';

const generalFailureMessage = 'Something went wrong, please try again';
const serverFailureMessage =
    'An error calling the API ocurred. Please try again';
const cacheFailureMessage =
    'Error retrieving data from Cache. Please try again';

class AdvicerCubit extends Cubit<AdvicerState> {
  final AdviceUseCases adviceUseCases;
  AdvicerCubit({required this.adviceUseCases}) : super(AdvicerInitial());

  void adviceRequested() async {
    emit(AdvicerStateLoading());
    adviceUseCases.getAdvice().then((response) {
      response.fold(
        (failure) =>
            emit(AdvicerStateError(message: _mapFailureToMessage(failure))),
        (advice) => emit(AdvicerStateLoaded(advice: advice.advice)),
      );
    });
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure) {
      case ServerFailure():
        return serverFailureMessage;
      case CacheFailure():
        return cacheFailureMessage;
      default:
        return generalFailureMessage;
    }
  }
}
