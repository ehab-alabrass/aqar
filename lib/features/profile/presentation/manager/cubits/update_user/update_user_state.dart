part of 'update_user_cubit.dart';

@immutable
abstract class UpdateUserState {}

class UpdateUserInitial extends UpdateUserState {}

class UpdateUserSuccess extends UpdateUserState {
  final String message;

  UpdateUserSuccess({required this.message});
}

class UpdateUserFailed extends UpdateUserState {
  final String message;

  UpdateUserFailed({required this.message});
}

class UpdateUserLoading extends UpdateUserState {}
