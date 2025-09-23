part of 'send_email_for_reset_password_cubit.dart';

@immutable
abstract class SendEmailForResetPasswordState {}

class SendEmailForResetPasswordInitial extends SendEmailForResetPasswordState {}

class SendEmailForResetPasswordSuccess extends SendEmailForResetPasswordState {
  final String message;

  SendEmailForResetPasswordSuccess({required this.message});
}

class SendEmailForResetPasswordFailed extends SendEmailForResetPasswordState {
  final String message;

  SendEmailForResetPasswordFailed({required this.message});
}

class SendEmailForResetPasswordLoading extends SendEmailForResetPasswordState {}
