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
  final List<bool> colorsVirtues = [];
  final List<bool> colorsDirections = [];
  final List<bool> colorsRent = [];
  late int categoryID;
  List<dynamic> has = [];
  List<int> roomsNumber = [];

  PropertyParam param = PropertyParam.newProperty();

  ConfigCubit({required this.getConfigUseCase}) : super(ConfigInitial());

  getConfig() async {
    emit(LoadingConfigState());
    final response = await getConfigUseCase.call();

    response.fold((failure) {
      emit(FailedConfigState());
    }, (success) {
      makeListStates(success.msg.publicationTypeProperty, colorsType);
      makeListStates(success.msg.claddingLevel, colorsCladdingLevel);
      makeListStates(success.msg.categoryRealEstate, colorsCategoryRealEstate);
      makeListStates(success.msg.ownershipType, colorsOwnerShip);
      makeListStates(success.msg.rentalPeriod, colorsRent);
      makeListStates(
          success.msg.categoryRealEstate![0].has, colorsCategoryRealEstateHas);
      makeListStatesWithOutInitialValue(
          success.msg.serviceAndVirtues, colorsVirtues);
      makeListStates(success.msg.direction, colorsDirections);
      has.addAll(success.msg.categoryRealEstate!);
      makeListRooms(success.msg.roomType, param.rooms);
      categoryID = success.msg.categoryRealEstate![0].id!;

      param.typePublicationId = success.msg.publicationTypeProperty![0].id;
      param.claddingLevelId = success.msg.claddingLevel![0].id;
      param.typeOwnerId = success.msg.ownershipType![0].id;
      param.rentalPeriod = success.msg.rentalPeriod!.first.id;
      param.categoryRealEstateTypeId =
          success.msg.categoryRealEstate![0].has![0].id;
      param.direction.add(success.msg.direction![0].id!);
      param.countLevel = 0;

      emit(SuccessConfigState(configEntity: success));
    });
  }

  makeListStates(list, convertedList) {
    convertedList.clear();
    convertedList.add(true);
    for (int i = 1; i < list.length; i++) {
      convertedList.add(false);
    }
  }

  makeListRooms(list, List<Room> convertedList) {
    convertedList.clear();

    for (int i = 0; i < list.length; i++) {
      convertedList.add(Room(id: list[i].id, number: 0));
    }
  }

  makeListStatesWithOutInitialValue(list, convertedList) {
    convertedList.clear();
    for (int i = 0; i < list.length; i++) {
      convertedList.add(false);
    }
  }

  changeStateColor(index, list) {
    for (int i = 0; i < list.length; i++) {
      list[i] = false;
    }
    list[index] = true;
  }

  changeOneItemColor(index, list) {
    list[index] = !list[index];
  }
}
