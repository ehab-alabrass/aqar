part of 'properties_for_fast_sell_cubit.dart';

@immutable
abstract class PropertiesForFastSellState {}

class PropertiesForFastSellInitial extends PropertiesForFastSellState {}

class PropertiesForFastSellSuccess extends PropertiesForFastSellState {
  final PropertyEntity propertyEntity;

  PropertiesForFastSellSuccess({required this.propertyEntity});
}

class PropertiesForFastSellFailed extends PropertiesForFastSellState {
  final String message;

  PropertiesForFastSellFailed({required this.message});
}

class PropertiesForFastSellLoading extends PropertiesForFastSellState {}
