part of 'get_floors_cubit.dart';

@immutable
abstract class GetFloorsState {}

class GetFloorsInitial extends GetFloorsState {}

class GetFloorsEmpty extends GetFloorsState {
  final String message;

  GetFloorsEmpty({required this.message});
}

class GetFloorsSuccess extends GetFloorsState {
  final FloorEntity entity;

  GetFloorsSuccess({required this.entity});
}

class GetFloorsFailed extends GetFloorsState {
  final String message;

  GetFloorsFailed({required this.message});
}

class GetFloorsLoading extends GetFloorsState {}
