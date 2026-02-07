import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'advicer_event.dart';
part 'advicer_state.dart';

class AdvicerBloc extends Bloc<AdvicerEvent, AdvicerState> {
  AdvicerBloc() : super(AdvicerInitial()) {
    /*on<AdviceRequestedEventwInputExample>((event, emit) {
      //UI calls AdviceRequestedEventwInputExample('johnny');
      // this bloc function will do something with that input
      print(event.name);

      //emit emit a state that I created
      emit(AdvicerStateLoading());
    });*/

    on<AdviceRequestedEvent>((event, emit) async {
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
    });
  }
}
