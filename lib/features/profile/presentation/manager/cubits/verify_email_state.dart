part of 'verify_email_cubit.dart';

@immutable
abstract class VerifyEmailState {}

class VerifyEmailInitial extends VerifyEmailState {}

class VerifyEmailSuccess extends VerifyEmailState {
  final String message;

  VerifyEmailSuccess({required this.message});
}

class VerifyEmailFailed extends VerifyEmailState {
  final String message;

  VerifyEmailFailed({required this.message});
}

class VerifyEmailLoading extends VerifyEmailState {}
