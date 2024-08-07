part of 'add_user_cubit.dart';

@immutable
abstract class AddUserState {}

class AddUserInitial extends AddUserState {}

class LoadingAddUserState extends AddUserState {}

class SuccessAddUserState extends AddUserState {
  final String message;

  SuccessAddUserState({required this.message});
}

class FailedAddUserState extends AddUserState {
  final String message;

  FailedAddUserState({required this.message});
}
