part of 'request_cubit.dart';

@immutable
abstract class RequestState {}

class RequestInitial extends RequestState {}

class RequestSuccess extends RequestState {
  final String message;

  RequestSuccess({required this.message});
}

class RequestFailed extends RequestState {
  final String message;

  RequestFailed({required this.message});
}

class RequestLoading extends RequestState {}
