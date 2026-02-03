part of 'advicer_bloc.dart';

sealed class AdvicerEvent {}

class AdviceRequestedEvent extends AdvicerEvent {}

class AdviceRequestedEventwInputExample extends AdvicerEvent {
  final String name;
  AdviceRequestedEventwInputExample({required this.name});
}
