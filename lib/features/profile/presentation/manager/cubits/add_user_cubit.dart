import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/profile/domain/usecases/register_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';

import '../../../../../core/params/user_param.dart';

part 'add_user_state.dart';

class AddUserCubit extends Cubit<AddUserState> {
  final RegisterUseCase registerUseCase;
  UserParam userParam = UserParam.newUser();

  AddUserCubit({required this.registerUseCase}) : super(AddUserInitial());

  Future<void> register(XFile? imageProfile) async {
    emit(LoadingAddUserState());
    final response = await registerUseCase.call(userParam, imageProfile);
    response.fold((failure) {
      emit(FailedAddUserState(message: _mapErrorMessage(failure)));
    }, (success) {
      emit(SuccessAddUserState(message: ''));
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
