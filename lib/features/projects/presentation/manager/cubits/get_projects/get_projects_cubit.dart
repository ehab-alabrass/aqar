import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/projects/domain/entities/project_entity.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../domain/usecases/get_projects_use_case.dart';

part 'get_projects_state.dart';

class GetProjectsCubit extends Cubit<GetProjectsState> {
  final GetProjectsUseCase getProjectsUseCase;

  GetProjectsCubit({required this.getProjectsUseCase})
      : super(GetProjectsInitial());

  Future<void> getProjects() async {
    emit(GetProjectsLoading());
    final response = await getProjectsUseCase.call();
    response.fold((failure) {
      emit(GetProjectsFailed(message: _mapErrorMessage(failure)));
    }, (entity) {
      if (entity.data!.isNotEmpty) {
        emit(GetProjectsSuccess(entity: entity));
      } else {
        emit(GetProjectsEmpty(message: "لا يوجد مشاريع حاليا"));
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
