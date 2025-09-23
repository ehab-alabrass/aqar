import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/public_features/address/domain/entities/governorate_entity.dart';
import 'package:aqar/core/public_features/address/domain/usecases/get_governorate_use_case.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'governorate_state.dart';

class GovernorateCubit extends Cubit<GovernorateState> {
  final GetGovernorateUseCase getGovernorateUseCase;
  late int govId;
  late String govName;

  GovernorateCubit({required this.getGovernorateUseCase})
      : super(GovernorateInitial());

  Future<void> getGovernorate() async {
    emit(GovernorateLoading());
    final response = await getGovernorateUseCase.call();
    response.fold((failure) {
      emit(GovernorateFailed(message: _mapErrorMessage(failure)));
    }, (success) {
      govId = success.governorates.first.id;
      govName = success.governorates.first.name;
      emit(GovernorateSuccess(governorates: success));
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
