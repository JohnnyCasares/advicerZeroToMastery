import 'package:advicer/domain/usescases/advice_usescases.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'advicer_state.dart';

class AdvicerCubit extends Cubit<AdvicerState> {
  AdvicerCubit() : super(AdvicerInitial());

  final AdviceUseCases adviceUseCases = AdviceUseCases();

  void adviceRequested() async {
    emit(AdvicerStateLoading());

    adviceUseCases.getAdvice().then((response) {
      if (response == null) {
        emit(
          AdvicerStateError(message: 'There was an error getting your advice'),
        );
      } else {
        emit(AdvicerStateLoaded(advice: response.advice));
      }
    });
  }
}
