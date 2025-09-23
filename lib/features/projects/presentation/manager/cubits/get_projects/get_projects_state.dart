part of 'get_projects_cubit.dart';

@immutable
abstract class GetProjectsState {}

class GetProjectsInitial extends GetProjectsState {}

class GetProjectsEmpty extends GetProjectsState {
  final String message;

  GetProjectsEmpty({required this.message});
}

class GetProjectsSuccess extends GetProjectsState {
  final ProjectEntity entity;

  GetProjectsSuccess({required this.entity});
}

class GetProjectsFailed extends GetProjectsState {
  final String message;

  GetProjectsFailed({required this.message});
}

class GetProjectsLoading extends GetProjectsState {}
