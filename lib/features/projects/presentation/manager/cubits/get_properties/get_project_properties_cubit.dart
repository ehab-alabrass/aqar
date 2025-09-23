import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/projects/domain/entities/property_project_entity.dart';
import 'package:aqar/features/projects/domain/usecases/get_project_properties_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_project_properties_state.dart';

class GetProjectPropertiesCubit extends Cubit<GetProjectPropertiesState> {
  final GetProjectPropertiesUseCase getProjectPropertiesUseCase;

  GetProjectPropertiesCubit({required this.getProjectPropertiesUseCase})
      : super(GetProjectPropertiesInitial());

  Future<void> getProjectProperties(int towerId, int floorNumber) async {
    emit(GetProjectPropertiesLoading());
    final response =
        await getProjectPropertiesUseCase.call(towerId, floorNumber);
    response.fold((failure) {
      emit(GetProjectPropertiesFailed(message: _mapErrorMessage(failure)));
    }, (entity) {
      if (entity.data!.isNotEmpty) {
        emit(GetProjectPropertiesSuccess(entity: entity));
      } else {
        emit(GetProjectPropertiesEmpty(message: "لا يوجد أبراج حاليا"));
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
