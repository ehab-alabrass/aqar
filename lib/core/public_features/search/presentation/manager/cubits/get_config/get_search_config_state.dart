part of 'get_search_config_cubit.dart';

@immutable
abstract class GetSearchConfigState {}

class GetSearchConfigInitial extends GetSearchConfigState {}

class GetSearchConfigSuccess extends GetSearchConfigState {
  final ConfigEntity entity;

  GetSearchConfigSuccess({required this.entity});
}

class GetSearchConfigFailed extends GetSearchConfigState {
  final String message;

  GetSearchConfigFailed({required this.message});
}

class GetSearchConfigLoading extends GetSearchConfigState {}
