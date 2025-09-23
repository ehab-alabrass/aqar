import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:aqar/features/properties/domian/usecases/get_properties_fast_sell_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'properties_for_fast_sell_state.dart';

class PropertiesForFastSellCubit extends Cubit<PropertiesForFastSellState> {
  final GetPropertiesFastSellUseCase getPropertiesFastSellUseCase;
  int pageNumber = 1;
  String? nextPage;
  String? prevPage;
  int numberOfItems = 0;

  PropertiesForFastSellCubit({required this.getPropertiesFastSellUseCase})
      : super(PropertiesForFastSellInitial());

  Future<void> getProperties() async {
    emit(PropertiesForFastSellLoading());
    final response = await getPropertiesFastSellUseCase.call(pageNumber);
    response.fold((failure) {
      emit(PropertiesForFastSellFailed(message: _mapErrorMessage(failure)));
    }, (success) {
      numberOfItems = success.data.length;
      nextPage = success.links!.next;
      prevPage = success.links!.prev;

      emit(PropertiesForFastSellSuccess(propertyEntity: success));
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
