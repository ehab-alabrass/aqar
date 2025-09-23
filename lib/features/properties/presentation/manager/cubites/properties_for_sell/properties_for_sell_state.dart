part of 'properties_for_sell_cubit.dart';

@immutable
abstract class PropertiesForSellState {}

class PropertiesForSellInitial extends PropertiesForSellState {}

class PropertiesForSellSuccess extends PropertiesForSellState {
  final PropertyEntity propertyEntity;

  PropertiesForSellSuccess({required this.propertyEntity});
}

class PropertiesForSellFailed extends PropertiesForSellState {
  final String message;

  PropertiesForSellFailed({required this.message});
}

class PropertiesForSellLoading extends PropertiesForSellState {}
