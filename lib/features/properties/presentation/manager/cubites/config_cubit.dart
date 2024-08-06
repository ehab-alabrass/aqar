
import 'package:aqar/core/params/property_param.dart';
import 'package:aqar/features/properties/domian/entities/config_entity.dart';
import 'package:aqar/features/properties/domian/usecases/get_config_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'config_state.dart';

class ConfigCubit extends Cubit<ConfigState> {
  final GetConfigUseCase getConfigUseCase;
  final List<bool> colorsType = [];
  final List<bool> colorsOwnerShip = [];
  final List<bool> colorsCladdingLevel = [];
  final List<bool> colorsCategoryRealEstate = [];
  final List<bool> colorsCategoryRealEstateHas = [];
  List<dynamic> has = [];




  final PropertyParam param;
  ConfigCubit({required this.getConfigUseCase,required this.param}) : super(ConfigInitial());

  getConfig()async{
    emit(LoadingConfigState());
    final response = await getConfigUseCase.call();

    response.fold((failure){
      emit(FailedConfigState());

    },
            (success){

      makeListStates(success.msg.publicationTypeProperty, colorsType);
      makeListStates(success.msg.claddingLevel, colorsCladdingLevel);
      makeListStates(success.msg.categoryRealEstate, colorsCategoryRealEstate);
      makeListStates(success.msg.ownershipType, colorsOwnerShip);
      makeListStates(success.msg.categoryRealEstate![0].has, colorsCategoryRealEstateHas);
      has.addAll(success.msg.categoryRealEstate!);
     
      param.typePublicationId = success.msg.publicationTypeProperty![0].id;
      param.categoryRealEstateTypeId = success.msg.categoryRealEstate![0].id;
      param.typeOwnerId = success.msg.ownershipType![0].id;
      param.categoryRealEstateTypeId = success.msg.categoryRealEstate![0].has![0].id;

      emit(SuccessConfigState(configEntity: success));



            });
  }
  
 
  makeListStates(list,convertedList){
    convertedList.clear();
    convertedList.add(true);
    for(int i =1 ;i<list.length;i++){
      convertedList.add(false);
    }

  }

  changeStateColor(index,list)
  {
    for(int i =0 ; i<list.length;i++){
      list[i] = false;

    }
    list[index]=true;

  }
}
