import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:aqar/features/properties/domian/usecases/get_properties_fast_sell_use_case.dart';
import 'package:aqar/features/properties/domian/usecases/get_properties_rent_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';

part 'properties_for_rent_state.dart';

class PropertiesForRentCubit extends Cubit<PropertiesForRentState> {
  final GetPropertiesRentUseCase getPropertiesRentUseCase;
  int pageNumber = 1;
  String? nextPage;
  String? prevPage;
  int numberOfItems = 0;

  PropertiesForRentCubit({required this.getPropertiesRentUseCase})
      : super(PropertiesForRentInitial());

  Future<void> getProperties() async {
    emit(PropertiesForRentLoading());
    final response = await getPropertiesRentUseCase.call(pageNumber);
    response.fold((failure) {
      emit(PropertiesForRentFailed(message: _mapErrorMessage(failure)));
    }, (success) {
      numberOfItems = success.data.length;
      nextPage = success.links!.next;
      prevPage = success.links!.prev;

      log(nextPage.toString());
      emit(PropertiesForRentSuccess(propertyEntity: success));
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
