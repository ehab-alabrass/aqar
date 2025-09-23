//هون عملي توابع اظهار اليرت توابع اضافة خدمة وكلشي للخدمات

import '../../data_layer/models/deleteEnableDisable/deleteEnableDisable_model.dart';
import '../../data_layer/models/service/addServiceCtegory_model.dart';

abstract class ServiceState {}

class ServiceInitialState extends ServiceState{}

class LoadServicesState extends ServiceState{}
class SuccessLoadServicesState extends ServiceState{}
class ErrorLoadServicesState extends ServiceState{}

class LoadPractitionersState extends ServiceState{}
class SuccessLoadPractitionersState extends ServiceState{}
class ErrorLoadPractitionersState extends ServiceState{}

class LoadServicesSearchResultState extends ServiceState{}
class SuccessLoadServicesSearchResultState extends ServiceState{}
class ErrorLoadServicesSearchResultState extends ServiceState{}

class LoadTestSearchResultState extends ServiceState{}
class SuccessLoadTestSearchResultState extends ServiceState{}
class ErrorLoadTestSearchResultState extends ServiceState{}
class StopTestSearchResultState extends ServiceState{}


class LoadAddServicesCategoryState extends ServiceState{}
class SuccessAddServicesCategoryState extends ServiceState{
  AddServiceCategoryModel addServiceCategoryModel;
  SuccessAddServicesCategoryState(this.addServiceCategoryModel);
}
class ErrorAddServicesCategoryState extends ServiceState{
  String error;
  ErrorAddServicesCategoryState(this.error);
}

class LoadEditeServicesCategoryState extends ServiceState{}

class SuccessEditeServicesCategoryState extends ServiceState{
  DeleteEnableDisableModel deleteEnableDisableModel;
  SuccessEditeServicesCategoryState(this.deleteEnableDisableModel);
}
class ErrorEditeServicesCategoryState extends ServiceState{
  String error;
  ErrorEditeServicesCategoryState(this.error);
}

class LoadAddPractitionerState extends ServiceState{}
class SuccessLoadAddPractitionerState extends ServiceState{}
class ErrorLoadAddPractitionerState extends ServiceState{}


class LoadPractitionersSearchResultState extends ServiceState{}
class SuccessLoadPractitionersSearchResultState extends ServiceState{}
class ErrorLoadPractitionersSearchResultState extends ServiceState{}
class StopPractitionersSearchResultState extends ServiceState{}


class ReFreashState extends ServiceState{}


