import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/search_param.dart';
import 'package:aqar/core/public_features/search/domian/usecases/search_property_use_case.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'search_on_property_state.dart';

class SearchOnPropertyCubit extends Cubit<SearchOnPropertyState> {
  final SearchPropertyUseCase searchPropertyUseCase;

  SearchOnPropertyCubit({required this.searchPropertyUseCase})
      : super(SearchOnPropertyInitial());

  Future<void> search(String string) async {
    emit(SearchOnPropertyLoading());
    final response = await searchPropertyUseCase.call(string);
    response.fold((failure) {
      emit(SearchOnPropertyFailed(message: _mapErrorMessage(failure)));
    }, (success) {
      if (success.data.isNotEmpty) {
        emit(SearchOnPropertySuccess(entity: success));
      } else {
        emit(SearchOnPropertySuccessEmpty(message: "لا يوجد نتائج حاول مجددا"));
      }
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
