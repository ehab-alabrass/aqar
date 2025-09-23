part of 're_send_code_cubit.dart';

@immutable
abstract class ReSendCodeState {}

class ReSendCodeInitial extends ReSendCodeState {}

class ReSendCodeSuccess extends ReSendCodeState {
  final String message;

  ReSendCodeSuccess({required this.message});
}

class ReSendCodeFailed extends ReSendCodeState {
  final String message;

  ReSendCodeFailed({required this.message});
}

class ReSendCodeLoading extends ReSendCodeState {}
