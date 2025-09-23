import 'package:aqar/features/lujain/Bussnies_logic_layer/myproperty/state.dart';
import 'package:aqar/features/lujain/data_layer/repositories/proerty.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data_layer/models/myProperty/myPropertyCategories_model.dart';
import '../../data_layer/models/myProperty/myProperty_model.dart';

class PropertyCubit extends Cubit<PropertyState> {
  PropertyCubit() : super(InitialState());

  static PropertyCubit get(context) => BlocProvider.of(context);

  List<String> categorise = [];
  List<dynamic> results = [];

  PropertyClass propertyClass = PropertyClass();
  MyPropertyModel? propertymodel;

  List<UnavailableProperty> uncomplete = [];
  List<UnavailableProperty> unavailableProperty = [];
  List<UnavailableProperty> complete = [];

  // List<UnavailableProperty> unavailable=[];
  List<dynamic> all_MyProperty = [];

  void getMyProperty(int index) async {
    uncomplete.clear();
    unavailableProperty.clear();
    complete.clear();
    // unavailable.clear();
    all_MyProperty.clear();
    try {
      print("1--------------");
      emit(LoadMyPropertyState());
      final myProperty = await propertyClass.getMyProperty(index);
      print("2-----------");
      print(myProperty.toString());
      propertymodel = MyPropertyModel.fromJson(myProperty);
      print("3------------");
      uncomplete = propertymodel!.properties.properties.uncomplete;
      print(uncomplete);
      unavailableProperty =
          propertymodel!.properties.properties.unavailableProperty;
      print(unavailableProperty);
      complete = propertymodel!.properties.properties.complete;
      print(complete);
      // unavailable=propertymodel!.properties.properties.unavailable;
      // print(unavailable);
      all_MyProperty = [
        uncomplete,
        unavailableProperty,
        complete,
      ];
      print(all_MyProperty);
      results = all_MyProperty[0];
      emit(SuccessLoadMyPropertyState());
    } catch (e) {
      print(e.toString());
      emit(ErrorLoadMyPropertyState());
    }
  }

  MyPropertyCategoriesModel? myPropertyCategoriesModel;

  void getCategories(int index) async {
    try {
      print("1--------------");
      emit(LoadMyCatrgoriesState());
      final myProperty = await propertyClass.getMyCategorise();
      print("2-----------");
      print(myProperty.toString());
      myPropertyCategoriesModel =
          MyPropertyCategoriesModel.fromJson(myProperty);
      print("3------------");
      print(myPropertyCategoriesModel);
      getMyProperty(index + 1);
      emit(SuccessLoadMyCatrgoriesState());
    } catch (e) {
      print(e.toString());
      emit(ErrorLoadMyCatrgoriesState());
    }
  }

  int curruntindex = 0;

  ChangeIndexMyPropertyOrdersState(int index) {
    curruntindex = index;
    // print("all_orders${all_MyProperty.length}");
    print("curruntindex${curruntindex}");
    results = all_MyProperty[curruntindex];
    // getFetures(index);
    print("results${results}");
    emit(ChangeIndexBarState());
    // getFetures(index);
    // print("fetures${fetures}");
    // emit(FillFeturesListState());
    return results;
  }

  getCurruntIndex() {
    return curruntindex;
  }

  void getFetures(int index) {
    // for(int j=0;j<results[index].room.length;j++){
    //   print(results[index].room[j].type);
    //   rooms.add(results[index].room[j].type);
    //   emit(FillRoomListState());
    // }
    // return fetures;
  }

  List<String> rooms = [];

  getRoom(int index) {
    for (int j = 0; j < results[index].room.length; j++) {
      print(results[index].room[j].type);
      rooms.add(results[index].room[j].type);
      emit(FillRoomListState());
    }
  }

  Future<void> refreshList(int index) async {
    await Future.delayed(Duration(seconds: 2));
    getMyProperty(index + 1);
    emit(ReFreashState());
    print("refreashed");
  }
}
