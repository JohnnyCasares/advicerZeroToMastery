part of 'advicer_bloc.dart';

sealed class AdvicerEvent extends Equatable {
  @override
  List<Object?> get props => throw UnimplementedError();
}

class AdviceRequestedEvent extends AdvicerEvent {}

class AdviceRequestedEventwInputExample extends AdvicerEvent {
  final String name;
  AdviceRequestedEventwInputExample({required this.name});

  @override
  List<Object?> get props => [name];
}
