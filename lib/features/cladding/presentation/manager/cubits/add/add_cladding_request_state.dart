part of 'add_cladding_request_cubit.dart';

@immutable
abstract class AddCladdingRequestState {}

class AddCladdingRequestInitial extends AddCladdingRequestState {}

class AddCladdingRequestSuccess extends AddCladdingRequestState {
  final String message;

  AddCladdingRequestSuccess({required this.message});
}

class AddCladdingRequestFailed extends AddCladdingRequestState {
  final String message;

  AddCladdingRequestFailed({required this.message});
}

class AddCladdingRequestLoading extends AddCladdingRequestState {}
