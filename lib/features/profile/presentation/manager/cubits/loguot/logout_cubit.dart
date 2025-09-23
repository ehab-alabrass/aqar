import 'dart:developer';

import 'package:aqar/features/profile/domain/usecases/logout_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/errors/failures.dart';
import '../../../../../../core/utils/constatnts/response_messages.dart';

part 'logout_state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  final LogoutUseCase logoutUseCase;

  LogoutCubit({required this.logoutUseCase}) : super(LogoutInitial());

  Future<void> logout() async {
    emit(LogoutLoading());
    final response = await logoutUseCase.call();
    response.fold((failure) {
      emit(LogoutFailed(message: _mapErrorMessage(failure)));
    }, (success) {
      emit(LogoutSuccess(message: ""));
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
