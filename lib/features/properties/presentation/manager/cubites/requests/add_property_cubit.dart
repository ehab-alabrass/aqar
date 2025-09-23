import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/properties/domian/usecases/add_property_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/params/property_param.dart';

part 'add_property_state.dart';

class AddPropertyCubit extends Cubit<AddPropertyState> {
  final AddPropertyUseCase addPropertyUseCase;
  late PropertyParam param;

  AddPropertyCubit({required this.addPropertyUseCase, required this.param})
      : super(AddPropertyInitial());

  Future<void> addProperty(List<XFile?> oP, List<XFile?> pP) async {
    emit(AddPropertyLoading());
    final response = await addPropertyUseCase.call(param, oP, pP);
    response.fold((failure) {
      emit(AddPropertyFailed(message: _mapErrorMessage(failure)));
    }, (success) {
      emit(AddPropertySuccess(message: ""));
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
      case const (ImageSizeFailure):
        log("wrong input : ${failure.runtimeType.toString()}");
        return ErrorMessages.IMAGE_SIZE_ERROR;
      default:
        log("Un Expected : ${failure.runtimeType.toString()}");
        return ErrorMessages.UNEXPICTED_FAILURE_MESSAGE;
    }
  }
}
