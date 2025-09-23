part of 'add_property_cubit.dart';

@immutable
abstract class AddPropertyState {}

class AddPropertyInitial extends AddPropertyState {}

class AddPropertySuccess extends AddPropertyState {
  final String message;

  AddPropertySuccess({required this.message});
}

class AddPropertyFailed extends AddPropertyState {
  final String message;

  AddPropertyFailed({required this.message});
}

class AddPropertyFailedImageSize extends AddPropertyState {
  final String message;

  AddPropertyFailedImageSize({required this.message});
}

class AddPropertyLoading extends AddPropertyState {}
