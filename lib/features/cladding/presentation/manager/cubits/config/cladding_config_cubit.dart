import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/cladding_param.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/cladding/domain/entities/config_cladding_entity.dart';
import 'package:aqar/features/cladding/domain/use_cases/get_cladding_config_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'cladding_config_state.dart';

class CladdingConfigCubit extends Cubit<CladdingConfigState> {
  final GetCladdingConfigUseCase getCladdingConfigUseCase;
  CladdingParam param = CladdingParam.newRequest();

  CladdingConfigCubit({required this.getCladdingConfigUseCase})
      : super(CladdingConfigInitial());
  final List<bool> colorsPledgeType = [];
  final List<bool> colorsOwnerShipType = [];
  final List<bool> colorsCladdingType = [];
  final List<bool> colorsCategoryRealEstateType = [];

  Future<void> getConfig() async {
    emit(CladdingConfigLoading());

    final response = await getCladdingConfigUseCase.call();
    response.fold((failure) {
      emit(CladdingConfigFailed(message: _mapErrorMessage(failure)));
    }, (success) {
      makeListStates(success.data.pledgeType, colorsCladdingType);
      makeListStates(success.data.pledgeType[0].stage, colorsPledgeType);
      makeListStates(success.data.ownershipType, colorsOwnerShipType);
      makeListStates(
          success.data.categoryRealEstate, colorsCategoryRealEstateType);

      param.category_real_estate_type_id =
          success.data.categoryRealEstate[0].id;
      param.type_owner_id = success.data.ownershipType[0].id;
      param.pledge_type_id = success.data.pledgeType[0].id;

      emit(CladdingConfigSuccess(claddingEntity: success));
    });
  }

  makeListStates(list, convertedList) {
    convertedList.clear();
    convertedList.add(true);
    for (int i = 1; i < list.length; i++) {
      convertedList.add(false);
    }
  }

  changeStateColor(index, list) {
    for (int i = 0; i < list.length; i++) {
      list[i] = false;
    }
    list[index] = true;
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
