import 'package:aqar/features/lujain/Bussnies_logic_layer/myServices/states.dart';
import 'package:aqar/features/lujain/constants/letters.dart';
import 'package:aqar/features/lujain/data_layer/models/myServices/myServices_model.dart';
import 'package:aqar/features/lujain/data_layer/repositories/myServices.dart';
import 'package:aqar/features/lujain/data_layer/repositories/proerty.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data_layer/models/myProperty/myPropertyCategories_model.dart';
import '../../data_layer/models/myProperty/myProperty_model.dart';
import '../../data_layer/models/service/getAllCategoryService.dart';
import '../../data_layer/repositories/services.dart';

class MyServicesCubit extends Cubit<MyServicesState> {
  MyServicesCubit() : super(InitialState());

  static MyServicesCubit get(context) => BlocProvider.of(context);

  List<String> categorise = [];
  List<dynamic> results = [];
  List<String> categories = ["مفعل", "معطل"];

  MyServicesClass myServicesClass = MyServicesClass();
  MyServicesModel? myServicesModel;

  List<Available> available = [];
  List<Available> unavailable = [];
  List<dynamic> all_MyServicesOrders = [];

  void getMyServices(int index) async {
    available.clear();
    unavailable.clear();
    all_MyServicesOrders.clear();
    try {
      print("1--------------");
      emit(LoadMyServicesState());
      final myServices =
          await myServicesClass.getMyServicesOrdersByIndex(index);
      print("2-----------");
      print(myServices.toString());
      myServicesModel = MyServicesModel.fromJson(myServices);
      print("3------------");
      available = myServicesModel!.myServicesProvided.available;
      print(available);
      unavailable = myServicesModel!.myServicesProvided.unavailable;
      print(unavailable);
      all_MyServicesOrders = [
        available,
        unavailable,
      ];
      print(all_MyServicesOrders);
      results = all_MyServicesOrders[0];
      emit(SuccessLoadMyServicesState());
    } catch (e) {
      print(e.toString());
      emit(ErrorLoadMyServicesState());
    }
  }

  ServicesClass servicesClass = ServicesClass();
  ServiceModel? serviceModel;

  void getServicesCategories() async {
    try {
      print("1--------------");
      emit(LoadMyServicesCategoriesState());
      final categories = await servicesClass.getAllServices();
      print("2-----------");
      print(categories.toString());
      serviceModel = ServiceModel.fromJson(categories);
      print("3------------");
      emit(SuccessLoadMyServicesCategoriesState());
    } catch (e) {
      print(e.toString());
      emit(ErrorLoadMyServicesCategoriesState());
    }
  }

  int curruntindex = 0;

  ChangeIndexMyServicesOrdersState(int index) {
    curruntindex = index;
    print("all_orders${all_MyServicesOrders.length}");
    results = all_MyServicesOrders[curruntindex];
    print("results${results}");
    emit(ChangeIndexBarState());
    return results;
  }

  getcurruntindex() {
    return curruntindex;
  }

  Future<void> refreshList(int index) async {
    await Future.delayed(Duration(seconds: 2));
    getMyServices(index + 1);
    emit(ReFreashState());
    print("refreashed");
  }
}
