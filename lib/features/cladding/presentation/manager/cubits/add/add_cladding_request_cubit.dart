import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/cladding_param.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/cladding/domain/use_cases/add_cladding_request_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'add_cladding_request_state.dart';

class AddCladdingRequestCubit extends Cubit<AddCladdingRequestState> {
  final AddCladdingRequestUseCase addCladdingRequestUseCase;
  late CladdingParam param;

  AddCladdingRequestCubit(
      {required this.addCladdingRequestUseCase, required this.param})
      : super(AddCladdingRequestInitial());

  Future<void> addCladdingRequest() async {
    emit(AddCladdingRequestLoading());
    final response = await addCladdingRequestUseCase.call(param);
    response.fold((failure) {
      emit(AddCladdingRequestFailed(message: _mapErrorMessage(failure)));
    }, (success) {
      emit(AddCladdingRequestSuccess(message: ""));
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
