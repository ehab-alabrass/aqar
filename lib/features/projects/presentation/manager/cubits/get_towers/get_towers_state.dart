part of 'get_towers_cubit.dart';

@immutable
abstract class GetTowersState {}

class GetTowersInitial extends GetTowersState {}

class GetTowersEmpty extends GetTowersState {
  final String message;

  GetTowersEmpty({required this.message});
}

class GetTowersSuccess extends GetTowersState {
  final TowersEntity entity;

  GetTowersSuccess({required this.entity});
}

class GetTowersFailed extends GetTowersState {
  final String message;

  GetTowersFailed({required this.message});
}

class GetTowersLoading extends GetTowersState {}
