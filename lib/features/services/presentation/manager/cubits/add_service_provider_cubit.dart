import 'dart:developer';

import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/service_provider_param.dart';
import 'package:aqar/core/utils/constatnts/response_messages.dart';
import 'package:aqar/features/services/domain/usecases/add_service_provider_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';

part 'add_service_provider_state.dart';

class AddServiceProviderCubit extends Cubit<AddServiceProviderState> {
  final AddServiceProviderUseCase addServiceProviderUseCase;
  AddServiceProviderCubit( {required this.addServiceProviderUseCase}) : super(AddServiceProviderInitial());
   addServiceProvider (
       ServiceProviderParam param,
       List<XFile> business,
       List<XFile> identyfie
       )async{
     emit(LoadingState());
     final response = await addServiceProviderUseCase.call(param, business, identyfie);
     response.fold(
             (failure){
              emit(FailedAdd(message: _mapErrorMessage(failure)));

             },
             (_){
               emit(SuccessAdd(message: ''));

             }

     );


   }
  String _mapErrorMessage(Failure failure){
    switch(failure.runtimeType){
      case const (ServerFailure) :
        log("server : ${failure.toString()}");
        return ErrorMessages.SERVER_FAILURE_MESSAGE;
      case const (InternetFailure) :
        log("internet : ${failure.runtimeType.toString()}");
        return ErrorMessages.INTERNET_FAILURE_MESSAGE;
      case const (LoginFailure):
        log("login : ${failure.runtimeType.toString()}");
        return ErrorMessages.FAILED_LOGIN;
      case const ( WrongInputFailure):
        log("wrong input : ${failure.runtimeType.toString()}");
        return ErrorMessages.WRONG_INPUT;
      default:
        log("Un Expected : ${failure.runtimeType.toString()}");
        return ErrorMessages.UNEXPICTED_FAILURE_MESSAGE;
    }
  }

}
