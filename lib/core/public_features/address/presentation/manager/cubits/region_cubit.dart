import 'dart:developer';

import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/public_features/address/domain/entities/region_entity.dart';
import 'package:aqar/core/public_features/address/domain/usecases/get_regions_use_case.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


part 'region_state.dart';

class RegionCubit extends Cubit<RegionState> {
  final GetRegionsUseCase getRegionsUseCase;
  late String regName ;
  final UserParam userParam;
  RegionCubit( {required this.getRegionsUseCase,required this.userParam}) : super(RegionInitial());

Future<void> getRegions(int govId)async{
  log(" govId : ${govId.toString()}");
  emit(LoadingRegionState());
  final regions = await getRegionsUseCase.call(govId);

  regions.fold((_){
    emit(FailedRegionState());
  }, (success) {

    if(success.regions.isNotEmpty){
      userParam.setRegId(success.regions[0].id);
      regName = success.regions[0].name;
      log("succesState");
      emit(SuccessRegionState(regionEntity: success));
    }else{
      log("emptyState");
      emit(EmptyRegionState());
    }






  });

}
}
