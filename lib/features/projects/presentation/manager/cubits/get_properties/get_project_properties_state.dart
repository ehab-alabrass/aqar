part of 'get_project_properties_cubit.dart';

@immutable
abstract class GetProjectPropertiesState {}

class GetProjectPropertiesInitial extends GetProjectPropertiesState {}

class GetProjectPropertiesEmpty extends GetProjectPropertiesState {
  final String message;

  GetProjectPropertiesEmpty({required this.message});
}

class GetProjectPropertiesSuccess extends GetProjectPropertiesState {
  final PropertyProjectEntity entity;

  GetProjectPropertiesSuccess({required this.entity});
}

class GetProjectPropertiesFailed extends GetProjectPropertiesState {
  final String message;

  GetProjectPropertiesFailed({required this.message});
}

class GetProjectPropertiesLoading extends GetProjectPropertiesState {}
