import 'dart:developer';

import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/projects/domain/entities/towers_entity.dart';
import 'package:aqar/features/projects/domain/usecases/get_towers_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/errors/failures.dart';

part 'get_towers_state.dart';

class GetTowersCubit extends Cubit<GetTowersState> {
  final GetTowersUseCase getTowersUseCase;

  GetTowersCubit({required this.getTowersUseCase}) : super(GetTowersInitial());

  Future<void> getTowers(int projectId) async {
    emit(GetTowersLoading());
    final response = await getTowersUseCase.call(projectId);
    response.fold((failure) {
      emit(GetTowersFailed(message: _mapErrorMessage(failure)));
    }, (entity) {
      if (entity.data!.towers!.isNotEmpty) {
        emit(GetTowersSuccess(entity: entity));
      } else {
        emit(GetTowersEmpty(message: "لا يوجد أبراج حاليا"));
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
