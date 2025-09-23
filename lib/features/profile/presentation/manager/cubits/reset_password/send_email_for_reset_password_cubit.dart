import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/profile/domain/usecases/send_email_for_password_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'send_email_for_reset_password_state.dart';

class SendEmailForResetPasswordCubit
    extends Cubit<SendEmailForResetPasswordState> {
  final SendEmailForPasswordUseCase sendEmailForPasswordUseCase;
  UserParam param = UserParam.newUser();

  SendEmailForResetPasswordCubit({required this.sendEmailForPasswordUseCase})
      : super(SendEmailForResetPasswordInitial());

  Future<void> sendEmail() async {
    emit(SendEmailForResetPasswordLoading());
    final response = await sendEmailForPasswordUseCase.call(param);
    response.fold((failure) {
      emit(SendEmailForResetPasswordFailed(message: _mapErrorMessage(failure)));
    }, (success) {
      emit(SendEmailForResetPasswordSuccess(message: 'success'));
    });
  }

  String _mapErrorMessage(Failure failure) {
    switch (failure.runtimeType) {
      case const (ServerFailure):
        log("server : ${failure.toString()}");
        return ErrorMessages.SERVER_FAILURE_MESSAGE;
      case const (InternetFailure):
        log("internet : ${failure.runtimeType.toString()}");
        return ErrorMessages.INTERNET_FAILURE_MESSAGE;
      case const (LoginFailure):
        log("login : ${failure.runtimeType.toString()}");
        return ErrorMessages.FAILED_LOGIN;
      case const (WrongInputFailure):
        log("wrong input : ${failure.runtimeType.toString()}");
        return ErrorMessages.WRONG_INPUT;
      default:
        log("Un Expected : ${failure.runtimeType.toString()}");
        return ErrorMessages.UNEXPICTED_FAILURE_MESSAGE;
    }
  }
}
