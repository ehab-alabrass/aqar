import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/request_param.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/properties/domian/usecases/send_request_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'request_state.dart';

class RequestCubit extends Cubit<RequestState> {
  final SendRequestUseCase sendRequestUseCase;
  late RequestParam param;

  RequestCubit({required this.sendRequestUseCase}) : super(RequestInitial());

  Future<void> sendRequest() async {
    log(param.serialNumber.toString());
    log(param.description.toString());
    log(param.propertyID.toString());
    log(param.typePublicationId.toString());
    log(param.toJson().toString());
    emit(RequestLoading());
    final response = await sendRequestUseCase.call(param);
    response.fold((failure) {
      emit(RequestFailed(message: _mapErrorMessage(failure)));
    }, (success) {
      emit(RequestSuccess(message: "تم إرسال الطلب بنجاح"));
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
