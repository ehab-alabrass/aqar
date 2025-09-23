part of 'add_service_provider_cubit.dart';

@immutable
abstract class AddServiceProviderState {}

class AddServiceProviderInitial extends AddServiceProviderState {}

class AddServiceProviderLoading extends AddServiceProviderState {}

class AddServiceProviderSuccess extends AddServiceProviderState {
  final String message;

  AddServiceProviderSuccess({required this.message});


}

class AddServiceProviderFailed extends AddServiceProviderState {
  final String message;

  AddServiceProviderFailed({required this.message});


}
