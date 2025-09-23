import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/profile/domain/entities/user_entity.dart';
import 'package:aqar/features/profile/domain/usecases/get_user_information_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_user_state.dart';

class GetUserCubit extends Cubit<GetUserState> {
  final GetUserInformationUseCase getUserInformationUseCase;

  GetUserCubit({required this.getUserInformationUseCase})
      : super(GetUserInitial());

  Future<void> getInformation() async {
    emit(GetUserLoading());
    final response = await getUserInformationUseCase.call();
    response.fold((failure) {
      emit(GetUserFailed(message: _mapErrorMessage(failure)));
    }, (success) {
      emit(GetUserSuccess(entity: success));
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
