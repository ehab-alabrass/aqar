part of 'add_service_provider_cubit.dart';

@immutable
abstract class AddServiceProviderState {}

class AddServiceProviderInitial extends AddServiceProviderState {}
class LoadingState extends AddServiceProviderState{}
class SuccessAdd extends AddServiceProviderState{
  final String message;

  SuccessAdd({required this.message});

}
class FailedAdd extends AddServiceProviderState{
  final String message;

  FailedAdd({required this.message});
}
