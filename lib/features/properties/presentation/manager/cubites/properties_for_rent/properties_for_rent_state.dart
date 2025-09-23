part of 'properties_for_rent_cubit.dart';

@immutable
abstract class PropertiesForRentState {}

class PropertiesForRentInitial extends PropertiesForRentState {}

class PropertiesForRentSuccess extends PropertiesForRentState {
  final PropertyEntity propertyEntity;

  PropertiesForRentSuccess({required this.propertyEntity});
}

class PropertiesForRentFailed extends PropertiesForRentState {
  final String message;

  PropertiesForRentFailed({required this.message});
}

class PropertiesForRentLoading extends PropertiesForRentState {}
