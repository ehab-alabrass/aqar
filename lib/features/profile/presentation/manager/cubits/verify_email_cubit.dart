import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/profile/domain/usecases/verfiy_email_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'verify_email_state.dart';

class VerifyEmailCubit extends Cubit<VerifyEmailState> {
  final VerfiyEmailUseCase verfiyEmailUseCase;
  late UserParam param;

  VerifyEmailCubit({required this.verfiyEmailUseCase, required this.param})
      : super(VerifyEmailInitial());

  Future<void> verifyEmail() async {
    emit(VerifyEmailLoading());
    final response = await verfiyEmailUseCase.call(param);
    response.fold((failure) {
      emit(VerifyEmailFailed(message: _mapErrorMessage(failure)));
    }, (success) {
      emit(VerifyEmailSuccess(message: ""));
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
      case const (EmailIsNotVerifiedFailure):
        log("email is not verified: ${failure.runtimeType.toString()}");
        return ErrorMessages.EMAIL_NOT_VERIFIED_MESSAGE;
      default:
        log("Un Expected : ${failure.runtimeType.toString()}");
        return ErrorMessages.UNEXPICTED_FAILURE_MESSAGE;
    }
  }
}
