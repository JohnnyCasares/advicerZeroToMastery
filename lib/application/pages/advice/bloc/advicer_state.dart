part of 'advicer_bloc.dart';

sealed class AdvicerState extends Equatable {
  @override
  List<Object?> get props => throw UnimplementedError();
}

final class AdvicerInitial extends AdvicerState {}

final class AdvicerStateLoading extends AdvicerState {}

final class AdvicerStateLoaded extends AdvicerState {
  final String advice;
  AdvicerStateLoaded({required this.advice});

  @override
  List<Object?> get props => [advice];
}

final class AdvicerStateError extends AdvicerState {
  final String message;
  AdvicerStateError({required this.message});

  @override
  List<Object?> get props => [message];
}
