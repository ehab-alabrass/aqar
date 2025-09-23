import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/profile/domain/usecases/resend_verify_code_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 're_send_code_state.dart';

class ReSendCodeCubit extends Cubit<ReSendCodeState> {
  late UserParam param;
  final ResendVerifyCodeUseCase resendVerifyCodeUseCase;

  ReSendCodeCubit({required this.resendVerifyCodeUseCase, required this.param})
      : super(ReSendCodeInitial());

  Future<void> reSend() async {
    emit(ReSendCodeLoading());
    final response = await resendVerifyCodeUseCase.call(param);
    response.fold((failure) {
      emit(ReSendCodeFailed(message: _mapErrorMessage(failure)));
    }, (success) {
      emit(ReSendCodeSuccess(message: ''));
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
