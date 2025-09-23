part of 'reset_password_cubit.dart';

@immutable
abstract class ResetPasswordState {}

class ResetPasswordInitial extends ResetPasswordState {}

class ResetPasswordSuccess extends ResetPasswordState {
  final String message;

  ResetPasswordSuccess({required this.message});
}

class ResetPasswordFailed extends ResetPasswordState {
  final String message;

  ResetPasswordFailed({required this.message});
}

class ResetPasswordLoading extends ResetPasswordState {}
