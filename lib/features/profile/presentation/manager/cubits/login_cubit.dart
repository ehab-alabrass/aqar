import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/profile/domain/usecases/login_use_case.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase loginUseCase;
  UserParam param = UserParam.newUser();

  LoginCubit({required this.loginUseCase}) : super(LoginInitial());

  Future<void> login() async {
    emit(LoadingLogin());
    final response = await loginUseCase.call(param);
    response.fold((failure) {
      emit(FailedLogin(message: _mapErrorMessage(failure)));
    }, (success) {
      emit(SuccessLogin(message: ""));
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
