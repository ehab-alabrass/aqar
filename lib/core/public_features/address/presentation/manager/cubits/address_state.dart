part of 'address_cubit.dart';

@immutable
abstract class AddressState {}


class AddressInitial extends AddressState {}
class LoadingGovernorateState extends AddressState{}
class SuccessGovernorateState extends AddressState{
  final GovernorateEntity governorateEntity;


  SuccessGovernorateState( {required this.governorateEntity});
}
class FailedGovernorateState extends AddressState{}
//////////////////////////////////////////////////////////////////


