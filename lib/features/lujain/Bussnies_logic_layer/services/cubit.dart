import 'package:aqar/features/lujain/Bussnies_logic_layer/services/states.dart';
import 'package:aqar/features/lujain/data_layer/repositories/deleteEnableDisable.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data_layer/models/deleteEnableDisable/deleteEnableDisable_model.dart';
import '../../data_layer/models/service/addPractitioner_model.dart';
import '../../data_layer/models/service/addServiceCtegory_model.dart';
import '../../data_layer/models/service/practitione_model.dart';
import '../../data_layer/models/service/getAllCategoryService.dart';
import '../../data_layer/models/service/servicesSearch_model.dart';
import '../../data_layer/repositories/services.dart';

class ServiceCubit extends Cubit<ServiceState> {
  ServiceCubit() : super(ServiceInitialState());

  static ServiceCubit get(context) => BlocProvider.of(context);

  ServicesClass servicesClass = ServicesClass();

  //referesh
  Future<void> refreshList() async {
    await Future.delayed(Duration(seconds: 2));
    getallServices();
    emit(ReFreashState());
    print("refreashed");
  }

  //Services

  String? serviceName;
  ServiceModel? serviceModel;

  void getallServices() async {
    try {
      print("1--------------");
      emit(LoadServicesState());
      final services = await servicesClass.getAllServices();
      print("2-----------");
      print(services.toString());
      serviceModel = ServiceModel.fromJson(services);
      print("3------------");
      print(serviceModel!);
      // test=searchModel.categoryService;
      emit(SuccessLoadServicesState());
      fillSearchList();
    } catch (e) {
      print(e.toString());
      emit(ErrorLoadServicesState());
    }
  }

  void setServiceName(int index) {
    serviceName = serviceModel!.categories[index].name;
  }

  String getServiceName() {
    return serviceName!;
  }

  //search

  servicesSearchModel? searchModel;

  //
  // void servicesSearch(String searchValue) async {
  //   try {
  //     print("1--------------");
  //     emit(LoadServicesSearchResultState());
  //     final practitionersSearchResponse = await servicesClass.services_search(searchValue);
  //     print("2-----------");
  //     print(practitionersSearchResponse.toString());
  //     searchModel = servicesSearchModel.fromJson(practitionersSearchResponse);
  //     print("3------------");
  //     print(serviceModel);
  //
  //     emit(SuccessLoadServicesSearchResultState());
  //   } catch (e) {
  //     emit(ErrorLoadServicesSearchResultState());
  //   }
  // }
  //  ///test serach

  bool isSearching = false;

  void stopSearching() {
    isSearching = false;
    emit(StopTestSearchResultState());
  }

  //لازم تكون معباية بالكاتيغوري
  // List<CategoryService> test=searchModel.categoryService;
  // List<String> test=["lujain","mohamad","safa","bhjb","bhjll","huyft","lolo"];

  List<String>? test = [];

  void fillSearchList() {
    if (serviceModel == null) {
      // Handle the case when serviceModel is null.
      return;
    }
    for (final category in serviceModel!.categories) {
      test!.add(category.name);
    }
    print("The search list: $test");
  }

  List<String> test1 = [];
  List<int> testindex = [];
  List<String> testicon = [];

  void searchOfCategories(String testvalue) {
    emit(LoadTestSearchResultState());
    test1 =
        test!.where((item) => item.contains(testvalue)).cast<String>().toList();
    // حذف المحتوى السابق لقائمة testindex
    testindex.clear();

    // حلقة للحصول على موقع العناصر في test1 وإضافتها إلى testindex
    for (String item in test1) {
      int index = test!.indexOf(item);
      testindex.add(index);
    }
    testicon.clear();

    for (int i in testindex) {
      testicon.add(serviceModel!.categories[i].icon);
    }
    if (test1.isEmpty)
      emit(SuccessLoadTestSearchResultState());
    else
      emit(ErrorLoadTestSearchResultState());
  }

  AddServiceCategoryModel? addservicesategorymodel;

  void addServiceCategory({
    String? name,
    String? description,
  }) async {
    try {
      print("1--------------");
      emit(LoadAddServicesCategoryState());
      final result = await servicesClass.addServiceCategory(
        name: name,
        description: description,
      );
      print("2-----------");
      print(result.toString());
      addservicesategorymodel = AddServiceCategoryModel.fromJson(result);
      print("3------------");
      print(addservicesategorymodel);
      print(addservicesategorymodel!.msg);
      emit(SuccessAddServicesCategoryState(addservicesategorymodel!));
    } catch (e) {
      emit(ErrorAddServicesCategoryState(e.toString()));
    }
  }

  DeleteEnableDisableClass deleteEnableDisable = DeleteEnableDisableClass();
  DeleteEnableDisableModel? deleteEnableDisableModel;

  AddPractitionerModel? addPractitionerModel;

  void addPractitioner({
    String? token,
    String? name,
    String? descreption,
    String? email,
    String? mobile_number,
    int? category_service_id,
    int? governorate_id,
    // List<File> business,
    // List<File> identyfie,
  }) async {
    try {
      print("1--------------");
      emit(LoadAddPractitionerState());
      final result = await servicesClass.addPractitioner(
        name: name,
        descreption: descreption,
        token: token,
        email: email,
        mobile_number: mobile_number,
        category_service_id: category_service_id,
        governorate_id: governorate_id,
        // business:business,
        // identyfie:identyfie
      );
      print("2-----------");
      print(result.toString());
      addPractitionerModel = AddPractitionerModel.fromJson(result);
      print("3------------");
      print(addPractitionerModel);
      emit(SuccessLoadAddPractitionerState());
    } catch (e) {
      emit(ErrorLoadAddPractitionerState());
    }
  }

  //------------------------------------------------
  //Practitioners

  bool isSearching4Practitioners = false;
  PractitioneModel? practitioneModel;

  void getallPractitioners(int index) async {
    try {
      print("1--------------");
      emit(LoadPractitionersState());
      final practitioners = await servicesClass.getAllPractitioners(index);
      print("2-----------");
      print(practitioners.toString());
      practitioneModel = PractitioneModel.fromJson(practitioners);
      print("3------------");
      print(practitioneModel);
      emit(SuccessLoadPractitionersState());
      fillSearchPractitionerList();
    } catch (e) {
      emit(ErrorLoadPractitionersState());
    }
  }

//set to details + get it

  ServiceProvider? allpractitionerdetails;
  Map<String, dynamic>? practitionerdetails;

  void setPractitionerDetails(int index) {
    // allpractitionerdetails=practitioneModel.serviceProviders[index];
    practitionerdetails = {
      //"index":index
      // "name":allpractitionerdetails.name,
      // "status":allpractitionerdetails.status[index].type,
      // "address":allpractitionerdetails.address.governorate,
      "name": "وسيم",
      "index": index,
      "status": "متاح",
      "address": "دمشق ",
    };
  }

  // PractitioneModel getPractitionerDetails(){
  //   // setPractitionerDetails(1);
  //  return practitioneModel;
  //  }

  //search
  void stopSearching4Practitioners() {
    isSearching4Practitioners = false;
    emit(StopPractitionersSearchResultState());
  }

  List<String>? searchResultPractitioner = [];

  void fillSearchPractitionerList() {
    if (practitioneModel == null) {
      // Handle the case when serviceModel is null.
      return;
    }
    for (final item in practitioneModel!.serviceProviders) {
      searchResultPractitioner!.add(item.name);
    }
    print("The search list: $searchResultPractitioner");
  }

  void editeAddServiceCategoriesOrder({
    required int id,
    String? desicription,
    String? name,
  }) async {
    try {
      print("1--------------");
      emit(LoadEditeServicesCategoryState());
      final deleteenabledisable =
          await deleteEnableDisable.EditeAddServiceCategoriesOrder(
              id: id, description: desicription, name: name);
      print("2-----------");
      print(deleteenabledisable.toString());
      deleteEnableDisableModel =
          DeleteEnableDisableModel.fromJson(deleteenabledisable);
      print("3------------");
      print(deleteEnableDisableModel!.msg);
      emit(SuccessEditeServicesCategoryState(deleteEnableDisableModel!));
    } catch (e) {
      print(e.toString());
      emit(ErrorEditeServicesCategoryState(e.toString()));
    }
  }

  List<String>? result = [];

  void searchOfPractitioners(String testvalue) {
    emit(LoadTestSearchResultState());
    result = searchResultPractitioner!
        .where((item) => item.contains(testvalue))
        .cast<String>()
        .toList();
    if (test1.isEmpty)
      emit(SuccessLoadTestSearchResultState());
    else
      emit(ErrorLoadTestSearchResultState());
  }
}
