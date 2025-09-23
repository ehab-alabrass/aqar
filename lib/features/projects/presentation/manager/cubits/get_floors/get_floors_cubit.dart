import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/projects/domain/entities/floor_entity.dart';
import 'package:aqar/features/projects/domain/usecases/get_floors_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_floors_state.dart';

class GetFloorsCubit extends Cubit<GetFloorsState> {
  final GetFloorsUseCase getFloorsUseCase;

  GetFloorsCubit({required this.getFloorsUseCase}) : super(GetFloorsInitial());

  Future<void> getFloors(int projectId) async {
    emit(GetFloorsLoading());
    final response = await getFloorsUseCase.call(projectId);
    response.fold((failure) {
      emit(GetFloorsFailed(message: _mapErrorMessage(failure)));
    }, (entity) {
      if (entity.data!.floors!.isNotEmpty) {
        emit(GetFloorsSuccess(entity: entity));
      } else {
        emit(GetFloorsEmpty(message: "لا يوجد أبراج حاليا"));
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
