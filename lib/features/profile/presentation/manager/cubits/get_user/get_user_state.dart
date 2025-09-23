part of 'get_user_cubit.dart';

@immutable
abstract class GetUserState {}

class GetUserInitial extends GetUserState {}

class GetUserSuccess extends GetUserState {
  final UserEntity entity;

  GetUserSuccess({required this.entity});
}

class GetUserFailed extends GetUserState {
  final String message;

  GetUserFailed({required this.message});
}

class GetUserLoading extends GetUserState {}
