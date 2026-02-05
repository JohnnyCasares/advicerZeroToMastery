import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'advicer_state.dart';

class AdvicerCubit extends Cubit<AdvicerState> {
  AdvicerCubit() : super(AdvicerInitial());

  void adviceRequested() async {
    late String? adviceResponse;
    emit(AdvicerStateLoading());
    //execute business logic
    // get an advice
    debugPrint('Fake advice triggered');
    await Future.delayed(Duration(seconds: 3), () {
      adviceResponse = 'Fake advice: borra la cuenta xd';
      // adviceResponse = null;
    });
    debugPrint('Fake advice loaded');
    if (adviceResponse == null) {
      emit(
        AdvicerStateError(message: 'There was an error getting your advice'),
      );
    } else {
      emit(AdvicerStateLoaded(advice: adviceResponse!));
      debugPrint(adviceResponse);
    }
  }
}
