import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/public_features/address/domain/entities/governorate_entity.dart';
import 'package:aqar/core/public_features/address/domain/usecases/get_governorate_use_case.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


part 'address_state.dart';

class AddressCubit extends Cubit<AddressState> {


  final GetGovernorateUseCase getGovernoratesUseCase ;
   final UserParam userParam;
   late String govName;




  AddressCubit( {  required this.getGovernoratesUseCase,required this.userParam}) : super(AddressInitial());

  getGovernorate()async{
    emit(LoadingGovernorateState());
final response =  await getGovernoratesUseCase.call();
response.fold((_){
  emit(FailedGovernorateState());
},
    (success)async{
  if(success.governorates.isNotEmpty){
    userParam.setGovId(success.governorates[0].id);
    govName = success.governorates[0].name;
  }


  emit(SuccessGovernorateState(governorateEntity: success));



    });
  }


  // getTowns(int regId)async{
  //   emit(LoadingRegionState());
  //   final towns = await getTownsUseCase.call(regId);
  //   towns.fold((_){
  //     emit(FailedTownState());
  //   }, (success){
  //     if(success.towns.isNotEmpty){
  //       userParam.setTownId(success.towns[0].id);
  //       townName = success.towns[0].name;
  //     }
  //
  //     emit(SuccessTownState(townEntity: success));
  //   });
  //
  // }


}
