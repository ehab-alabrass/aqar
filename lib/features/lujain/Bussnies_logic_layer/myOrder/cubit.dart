import 'package:aqar/features/lujain/Bussnies_logic_layer/myOrder/states.dart';
import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/data_layer/models/myOrders/operation_model.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/navigat-to.dart';

// import 'package:aqar/features/lujain/presentaition_layer/screenes/myOrders/orderCategories.dart';
import 'package:aqar/features/lujain/presentaition_layer/screenes/services/all_services.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// import '../../data_layer/models/profile/myOrderById_model.dart';
import '../../data_layer/models/myOrders/addPractitionerOrders_model.dart';
import '../../data_layer/models/myOrders/addServicesCategoriesOrders_model.dart';
import '../../data_layer/models/myOrders/claddingOrders_model.dart';
import '../../data_layer/models/myOrders/editePractitionerOrders_model.dart';
import '../../data_layer/models/myOrders/eiteProperty_model.dart';
import '../../data_layer/models/myOrders/ordersCategorices_model.dart';
import '../../data_layer/models/myOrders/propertyOrders_model.dart';
import '../../data_layer/repositories/myorders.dart';
import '../../presentaition_layer/component/myRow.dart';
import '../../presentaition_layer/component/practitionerDetailesContainer.dart';
import '../../presentaition_layer/screenes/myOrders/addPractitionerOrder/addPractitionerOrders.dart';
import '../../presentaition_layer/screenes/myOrders/addServicesCategoriesOrder/addServicesCategoriesOrders.dart';
import '../../presentaition_layer/screenes/myOrders/claddingOrder/claddingOrders.dart';
import '../../presentaition_layer/screenes/myOrders/claddingOrder/cladingOrdersDetailes.dart';
import '../../presentaition_layer/screenes/myOrders/editePractitionerOrder/editePractitionerOrders.dart';
import '../../presentaition_layer/screenes/myOrders/OperationOrder/operationOrders.dart';
import '../../presentaition_layer/screenes/myOrders/editePropertyOrder/editePropertyOrders.dart';
import '../../presentaition_layer/screenes/myOrders/propertyOrder/orders.dart';
import '../../presentaition_layer/screenes/myOrders/secondaryOrdersCategories.dart';
import '../../presentaition_layer/screenes/test.dart';

class OrderCubit extends Cubit<OrderState> {
  OrderCubit() : super(InitialState());

  static OrderCubit get(context) => BlocProvider.of(context);

  List<dynamic>? results;

  GetMyOrdersByIndexClass getMyOrdersByIndexClass = GetMyOrdersByIndexClass();
  PropertyOrdersModel? propertyOrdersModel;
  List<Acceptable> propertyOrderAcceptList = [];
  List<dynamic> propertyOrderWaitingList = [];
  List<dynamic> propertyOrderUnAcceptableLis = [];
  List<dynamic> all_ordersPropertyOrderList = [];

  void getMyPropertyOrdersByIndexType(int index) async {
    try {
      propertyOrderAcceptList.clear();
      propertyOrderWaitingList.clear();
      propertyOrderUnAcceptableLis.clear();
      all_ordersPropertyOrderList.clear();

      print("1--------------");
      emit(LoadMyOrdersState());
      final result = await getMyOrdersByIndexClass.getMyOrdersByIndex(index);
      print("2-----------");
      print(result.toString());
      propertyOrdersModel = PropertyOrdersModel.fromJson(result);
      print("3------------");
      print(propertyOrdersModel);
      propertyOrderAcceptList.clear();
      propertyOrderAcceptList = propertyOrdersModel!.requests.acceptable;
      // print("acceptList${acceptList[0].type}");
      print("acceptList${propertyOrderAcceptList}");
      propertyOrderWaitingList.clear();
      propertyOrderWaitingList = propertyOrdersModel!.requests.waiting;
      print("waiting${propertyOrderWaitingList}");
      propertyOrderUnAcceptableLis.clear();
      propertyOrderUnAcceptableLis = propertyOrdersModel!.requests.unacceptable;
      print("unacceptable${propertyOrderUnAcceptableLis}");
      all_ordersPropertyOrderList.clear();
      all_ordersPropertyOrderList = [
        propertyOrderAcceptList,
        propertyOrderUnAcceptableLis,
        propertyOrderWaitingList
      ];
      print("all_orders${all_ordersPropertyOrderList}");
      results = all_ordersPropertyOrderList[0];
      emit(SuccessLoadMyOrdersState());
    } catch (e) {
      emit(ErrorLoadMyOrdersState());
    }
  }

  //
  // // PropertyOrdersModel ?operationOrdersModel;,,,,,,,,,,,,,,,,,,,,,,,,
  // List<Acceptable> operationOrderAcceptList=[];
  // List<dynamic> operationOrderWaitingList=[];
  // List<dynamic> operationOrderUnAcceptableLis=[];
  // List<dynamic>  all_operationordersPropertyOrderList=[];
  //
  // void getMyoperationOrdersByIndexType(int index) async {
  //   try {
  //     operationOrderAcceptList.clear();
  //     operationOrderWaitingList.clear();
  //     operationOrderUnAcceptableLis.clear();
  //     all_operationordersPropertyOrderList.clear();
  //
  //     print("1--------------");
  //     emit(LoadMyOrdersState());
  //     final result = await getMyOrdersByIndexClass.getMyOrdersByIndex(index);
  //     print("2-----------");
  //     print(result.toString());
  //     propertyOrdersModel = PropertyOrdersModel.fromJson(result);
  //     print("3------------");
  //     print(propertyOrdersModel);
  //     operationOrderAcceptList.clear();
  //     operationOrderAcceptList=propertyOrdersModel!.requests.acceptable;
  //     // print("acceptList${acceptList[0].type}");
  //     print("acceptList${propertyOrderAcceptList}");
  //     operationOrderWaitingList.clear();
  //     operationOrderWaitingList=propertyOrdersModel!.requests.waiting;
  //     print("waiting${propertyOrderWaitingList}");
  //     operationOrderUnAcceptableLis.clear();
  //     operationOrderUnAcceptableLis=propertyOrdersModel!.requests.unacceptable;
  //     print("unacceptable${propertyOrderUnAcceptableLis}");
  //     all_ordersPropertyOrderList.clear();
  //     all_ordersPropertyOrderList=[operationOrderAcceptList,  operationOrderUnAcceptableLis,operationOrderWaitingList];
  //     print("all_orders${all_ordersPropertyOrderList}");
  //     results=all_ordersPropertyOrderList[0];
  //     emit(SuccessLoadMyOrdersState());
  //   } catch (e) {
  //     emit(ErrorLoadMyOrdersState());
  //   }
  // }

//***********************************************
  OperationModel? operationModel;
  List<WaitingO> operationOrdersAcceptList = [];
  List<WaitingO> operationOrdersWaitingList = [];
  List<WaitingO> operationOrdersUnAcceptableLis = [];
  List<dynamic> all_operationOrdersList = [];

  void getAllOperationOreders(int index) async {
    print("index:::::::::::${index}");

    operationOrdersAcceptList.clear();
    operationOrdersWaitingList.clear();
    operationOrdersUnAcceptableLis.clear();
    all_operationOrdersList.clear();
    try {
      print("1--------------");
      emit(LoadMyOrdersState());
      final result = await getMyOrdersByIndexClass.getMyOrdersByIndex(index);
      print("22-----------");
      print(result.toString());
      operationModel = OperationModel.fromJson(result);
      print("operationModel${operationModel}");
      print("3------------");
      print(operationModel);
      operationOrdersAcceptList = operationModel!.requests.acceptable;
      print("acceptList${operationOrdersAcceptList}");
      operationOrdersWaitingList = operationModel!.requests.waiting;
      print("waiting${operationOrdersWaitingList}");
      operationOrdersUnAcceptableLis = operationModel!.requests.unacceptable;
      print("unacceptable${operationOrdersUnAcceptableLis}");
      all_operationOrdersList = [
        operationOrdersAcceptList,
        operationOrdersUnAcceptableLis,
        operationOrdersWaitingList
      ];
      print("all_orders${all_operationOrdersList}");
      results = all_operationOrdersList[0];
      print(results![0]);
      emit(SuccessLoadMyOrdersState());
    } catch (e) {
      emit(ErrorLoadMyOrdersState());
    }
  }

  AddPractitionerOrdersModel? addPractitionerOrdersModel;
  List<AcceptableA> addPractitionerOrdersAcceptList = [];
  List<AcceptableA> addPractitionerOrdersWaitingList = [];
  List<AcceptableA> addPractitionerOrdersUnAcceptableLis = [];
  List<dynamic> all_ordersAddPractitionerOrdersList = [];

  void getAddPractitionerOrdersByIndexType(int index) async {
    try {
      addPractitionerOrdersAcceptList.clear();
      addPractitionerOrdersWaitingList.clear();
      addPractitionerOrdersUnAcceptableLis.clear();
      all_ordersAddPractitionerOrdersList.clear();

      print("1--------------");
      emit(LoadMyOrdersState());
      final result = await getMyOrdersByIndexClass.getMyOrdersByIndex(index);
      print("2-----------");
      print(result.toString());
      addPractitionerOrdersModel = AddPractitionerOrdersModel.fromJson(result);
      print("3------------");
      print(addPractitionerOrdersModel);
      addPractitionerOrdersAcceptList =
          addPractitionerOrdersModel!.requests.acceptable;
      // print("acceptList${acceptList[0].type}");
      print("acceptList${addPractitionerOrdersAcceptList}");
      addPractitionerOrdersWaitingList =
          addPractitionerOrdersModel!.requests.waiting;
      print("waiting${addPractitionerOrdersWaitingList}");
      addPractitionerOrdersUnAcceptableLis =
          addPractitionerOrdersModel!.requests.unacceptable;
      print("unacceptable${addPractitionerOrdersUnAcceptableLis}");
      all_ordersAddPractitionerOrdersList = [
        addPractitionerOrdersAcceptList,
        addPractitionerOrdersUnAcceptableLis,
        addPractitionerOrdersWaitingList
      ];
      print("all_orders${all_ordersAddPractitionerOrdersList}");
      results = all_ordersAddPractitionerOrdersList[0];
      emit(SuccessLoadMyOrdersState());
    } catch (e) {
      emit(ErrorLoadMyOrdersState());
    }
  }

  EditePractitionerOrdersModel? editePractitionerOrdersModel;
  List<dynamic> editePractitionerOrdersAcceptList = [];
  List<dynamic> editePractitionerOrdersWaitingList = [];
  List<dynamic> editePractitionerOrdersUnAcceptableLis = [];
  List<dynamic> all_orderseditePractitionerOrdersList = [];

  void getEditePractitionerOrders(int index) async {
    try {
      editePractitionerOrdersAcceptList.clear();
      editePractitionerOrdersWaitingList.clear();
      editePractitionerOrdersUnAcceptableLis.clear();
      all_orderseditePractitionerOrdersList.clear();

      print("1--------------");
      emit(LoadMyOrdersState());
      final result = await getMyOrdersByIndexClass.getMyOrdersByIndex(index);
      print("2-----------");
      print(result.toString());
      editePractitionerOrdersModel =
          EditePractitionerOrdersModel.fromJson(result);
      print("3------------");
      print(editePractitionerOrdersModel);
      editePractitionerOrdersAcceptList =
          editePractitionerOrdersModel!.requests.acceptable;
      // print("acceptList${acceptList[0].type}");
      print("acceptList${addPractitionerOrdersAcceptList}");
      editePractitionerOrdersWaitingList =
          editePractitionerOrdersModel!.requests.waiting;
      print("waiting${addPractitionerOrdersWaitingList}");
      editePractitionerOrdersUnAcceptableLis =
          editePractitionerOrdersModel!.requests.unacceptable;
      print("unacceptable${addPractitionerOrdersUnAcceptableLis}");
      all_orderseditePractitionerOrdersList = [
        editePractitionerOrdersAcceptList,
        editePractitionerOrdersUnAcceptableLis,
        editePractitionerOrdersWaitingList
      ];
      print("all_orders${all_orderseditePractitionerOrdersList}");
      results = all_orderseditePractitionerOrdersList[0];
      emit(SuccessLoadMyOrdersState());
    } catch (e) {
      emit(ErrorLoadMyOrdersState());
    }
  }

  AddServicesCategoryOrdersModel? addServicesCategoryOrdersModel;
  List<Waiting> addServicesCategoryOrdersAcceptList = [];
  List<Waiting> addServicesCategoryOrdersWaitingList = [];
  List<Waiting> addServicesCategoryOrdersUnAcceptableLis = [];
  List<dynamic> all_ordersaddServicesCategoryOrdersList = [];

  void getAddServicesCategoryOrders(int index) async {
    try {
      addServicesCategoryOrdersAcceptList.clear();
      addServicesCategoryOrdersWaitingList.clear();
      addServicesCategoryOrdersUnAcceptableLis.clear();
      all_ordersaddServicesCategoryOrdersList.clear();

      print("1--------------");
      emit(LoadMyOrdersState());
      final result = await getMyOrdersByIndexClass.getMyOrdersByIndex(index);
      print("2-----------");
      print(result.toString());
      addServicesCategoryOrdersModel =
          AddServicesCategoryOrdersModel.fromJson(result);
      print("3------------");
      print(addServicesCategoryOrdersModel);
      addServicesCategoryOrdersAcceptList =
          addServicesCategoryOrdersModel!.requests.acceptable;
      // print("acceptList${acceptList[0].type}");
      print("acceptList${addServicesCategoryOrdersAcceptList}");
      addServicesCategoryOrdersWaitingList =
          addServicesCategoryOrdersModel!.requests.waiting;
      print("waiting${addServicesCategoryOrdersWaitingList}");
      addServicesCategoryOrdersUnAcceptableLis =
          addServicesCategoryOrdersModel!.requests.unacceptable;
      print("unacceptable${addServicesCategoryOrdersUnAcceptableLis}");
      all_ordersaddServicesCategoryOrdersList = [
        addServicesCategoryOrdersAcceptList,
        addServicesCategoryOrdersUnAcceptableLis,
        addServicesCategoryOrdersWaitingList
      ];
      print("all_orders${all_ordersaddServicesCategoryOrdersList}");
      print("all_orders${all_ordersaddServicesCategoryOrdersList}");
      results = all_ordersaddServicesCategoryOrdersList[0];
      print(results![0]);
      emit(SuccessLoadMyOrdersState());
    } catch (e) {
      emit(ErrorLoadMyOrdersState());
    }
  }

  CladdingOrdersModel? claddingOrdersModel;
  List<WaitingC> claddingOrdersAcceptList = [];
  List<WaitingC> claddingOrdersWaitingList = [];
  List<WaitingC> claddingOrdersUnAcceptableLis = [];
  List<dynamic> all_claddingOrdersList = [];

  void getCladdingOrders(int index) async {
    try {
      claddingOrdersAcceptList.clear();
      claddingOrdersWaitingList.clear();
      claddingOrdersUnAcceptableLis.clear();
      all_claddingOrdersList.clear();

      print("1--------------");
      emit(LoadMyOrdersState());
      final result = await getMyOrdersByIndexClass.getMyOrdersByIndex(index);
      print("2-----------");
      print(result.toString());
      claddingOrdersModel = CladdingOrdersModel.fromJson(result);
      print("3------------");
      print(claddingOrdersModel);
      claddingOrdersAcceptList = claddingOrdersModel!.requests.acceptable;
      // print("acceptList${claddingOrdersAcceptList[0].type}");
      print("acceptList${claddingOrdersAcceptList}");
      claddingOrdersWaitingList = claddingOrdersModel!.requests.waiting;
      print("waiting${claddingOrdersWaitingList}");
      claddingOrdersUnAcceptableLis =
          claddingOrdersModel!.requests.unacceptable;
      print("unacceptable${claddingOrdersUnAcceptableLis}");
      all_claddingOrdersList = [
        claddingOrdersAcceptList,
        claddingOrdersUnAcceptableLis,
        claddingOrdersWaitingList
      ];
      print("all_orders${all_claddingOrdersList}");
      results = all_claddingOrdersList[0];
      print(results![0]);
      emit(SuccessLoadMyOrdersState());
    } catch (e) {
      emit(ErrorLoadMyOrdersState());
    }
  }

///////888888888888888888888888888888888888888888888888888888888888///////////

  EditPropertyModel? editPropertyModel;
  List<WaitingEP> editePropertyOrdersAcceptList = [];
  List<WaitingEP> editePropertyOrdersWaitingList = [];
  List<WaitingEP> editePropertyOrdersUnAcceptableLis = [];
  List<dynamic> all_editePropertyOrdersList = [];

  void getEditePropertyOrders(int index) async {
    try {
      claddingOrdersAcceptList.clear();
      claddingOrdersWaitingList.clear();
      claddingOrdersUnAcceptableLis.clear();
      all_claddingOrdersList.clear();

      print("1--------------");
      emit(LoadMyOrdersState());
      final result = await getMyOrdersByIndexClass.getMyOrdersByIndex(index);
      print("2-----------");
      print(result.toString());
      editPropertyModel = EditPropertyModel.fromJson(result);
      print("3------------");
      print(editPropertyModel);
      editePropertyOrdersAcceptList = editPropertyModel!.requests.acceptable;
      // print("acceptList${claddingOrdersAcceptList[0].type}");
      print("acceptList${editePropertyOrdersAcceptList}");
      editePropertyOrdersWaitingList = editPropertyModel!.requests.waiting;
      print("waiting${editePropertyOrdersWaitingList}");
      editePropertyOrdersUnAcceptableLis =
          editPropertyModel!.requests.unacceptable;
      print("unacceptable${editePropertyOrdersUnAcceptableLis}");
      all_editePropertyOrdersList = [
        editePropertyOrdersAcceptList,
        editePropertyOrdersUnAcceptableLis,
        editePropertyOrdersWaitingList
      ];
      print("all_orders${all_editePropertyOrdersList}");
      results = all_editePropertyOrdersList[0];
      print(results![0]);
      emit(SuccessLoadMyOrdersState());
    } catch (e) {
      emit(ErrorLoadMyOrdersState());
    }
  }

  List<String> orders = [];
  OrdersCategoriseModel? ordersCategoriseModel;

  void getAllOredersCategories() async {
    try {
      print("1--------------");
      emit(LoadMyOrdersState());
      final result = await getMyOrdersByIndexClass.getAllOrdersCategories();
      print("2-----------");
      print(result.toString());
      ordersCategoriseModel = OrdersCategoriseModel.fromJson(result);
      print("3------------");
      print(
        ordersCategoriseModel!.allTypePublication[0].category,
      );
      for (int index = 0;
          index < ordersCategoriseModel!.allTypePublication.length;
          index++) {
        orders.add(ordersCategoriseModel!.allTypePublication[index].category);
      }

      emit(SuccessLoadMyOrdersState());
    } catch (e) {
      emit(ErrorLoadMyOrdersState());
    }
  }

  // List<String> orders=[];
  void getAllOperationOrdersCategories() async {
    try {
      print("1--------------");
      emit(LoadMyOrdersState());
      final result =
          await getMyOrdersByIndexClass.getAllOperationOrdersCategories();
      print("2-----------");
      print(result.toString());
      ordersCategoriseModel = OrdersCategoriseModel.fromJson(result);
      print("3------------");
      print(
        ordersCategoriseModel!.allTypePublication[0].category,
      );
      // for (int index = 0; index < ordersCategoriseModel.allRequests.length - 3; index++) {
      //   orders.add(ordersCategoriseModel.allRequests[index].type.type);
      // }

      emit(SuccessLoadMyOrdersState());
    } catch (e) {
      emit(ErrorLoadMyOrdersState());
    }
  }

  int curruntindex = 0;
  static Color defuletTextColor = AppColors.myBlue;

  List<Widget> orderStateButton(context) => [
        Text(
          "مقبول",
          style: TextStyle(
              color: defuletTextColor,
              fontWeight: FontWeight.bold,
              fontSize: MediaQuery.of(context).size.width / 19.sp),
        ),
        Text(
          "مرفوض",
          style: TextStyle(
              color: defuletTextColor,
              fontWeight: FontWeight.bold,
              fontSize: MediaQuery.of(context).size.width / 19.sp),
        ),
        Text(
          "معلق",
          style: TextStyle(
              color: defuletTextColor,
              fontWeight: FontWeight.bold,
              fontSize: MediaQuery.of(context).size.width / 19.sp),
        ),
      ];

  getcurruntIndex() {
    return curruntindex;
  }

  moveToSecondaryOrdersCategories(
      BuildContext context, String categoryName, var model) {
    if (categoryName == "العقارات") {
      navigateTo(
          context,
          SecondaryOrdersCategories(
              secondaryList: model.allTypePublication[0].types));
      emit(moveToSecondaryOrdersCategoriesState());
    } else {
      if (categoryName == "استأجار و شراء و بيع خاص") {
        navigateTo(
            context,
            SecondaryOrdersCategories(
                secondaryList: model.allTypePublication[2].types));
        emit(moveToSecondaryOrdersCategoriesState());
      } else {
        if (categoryName == "الخدمات") {
          navigateTo(
              context,
              SecondaryOrdersCategories(
                  secondaryList: model.allTypePublication[4].types));
          emit(moveToSecondaryOrdersCategoriesState());
        } else {
          if (categoryName == "الإكساء") {
            navigateTo(
                context,
                CladdingOrders(
                  ScreenName: "إكساء",
                  index: 7,
                ));
            emit(moveToSecondaryOrdersCategoriesState());
          } else {
            navigateTo(
                context,
                EditePropertyOrders(
                  ScreenName: "تعديل عقار",
                  index: 12,
                ));
            emit(moveToSecondaryOrdersCategoriesState());
          }
        }
      }
    }
  }

  moveToOrdersSecreens(BuildContext context, String orderName, int index) {
    if (orderName == "بيع" ||
        orderName == "إجار" ||
        orderName == "شراء خاص " ||
        orderName == "بيع سريع") {
      print("kkk");
      navigateTo(
          context,
          PropertyOrders(
            ScreenName: orderName,
            my_index: index,
          ));
      emit(moveToOrdersScreenState());
    } else {
      if (orderName == "استأجار" ||
          orderName == "بيع خاص" ||
          orderName == "شراء") {
        navigateTo(
            context,
            OperationOrders(
              ScreenName: orderName,
              my_index: index,
            ));
        emit(moveToOrdersScreenState());
      } else {
        if (orderName == "إضافة مقدم خدمة") {
          navigateTo(
              context,
              AddPractitionerOrders(
                ScreenName: orderName,
                my_index: index,
              ));
          emit(moveToOrdersScreenState());
        } else {
          if (orderName == "تعديل مقدم خدمة") {
            navigateTo(
                context,
                GetEditePractitionerOrders(
                  ScreenName: orderName,
                  my_index: index,
                ));
            emit(moveToOrdersScreenState());
          } else {
            if (orderName == "إضافة فئة خدمة") {
              navigateTo(
                  context,
                  AddServiceCategoriesOrders(
                    ScreenName: orderName,
                    my_index: index,
                  ));
              emit(moveToOrdersScreenState());
            }
          }
        }
      }
    }
  }

  ChangeIndexOrdersState(int index, String type) {
    curruntindex = index;
    if (type == "عقارات") {
      print("عقارات");
      print("all_orders${all_ordersPropertyOrderList.length}");
      results = all_ordersPropertyOrderList[curruntindex];
      print("results${results}");
      emit(ChangeIndexBarState());
      return results;
    } else {
      if (type == "شراء و بيع خاص و استئجار") {
        print("all_orders${all_operationOrdersList.length}");
        results = all_operationOrdersList[curruntindex];
        print("results${results}");
        emit(ChangeIndexBarState());
        return results;
      } else {
        if (type == "إضافة مقدم خدمة") {
          results = all_ordersAddPractitionerOrdersList[curruntindex];
          print("results${results}");
          emit(ChangeIndexBarState());
          return results;
        } else {
          if (type == "تعديل مقدم خدمة") {
            results = all_orderseditePractitionerOrdersList[curruntindex];
            print("results${results}");
            emit(ChangeIndexBarState());
            return results;
          } else {
            if (type == "إضافة فئة خدمة") {
              results = all_ordersaddServicesCategoryOrdersList[curruntindex];
              print("results${results}");
              emit(ChangeIndexBarState());
              return results;
            } else {
              if (type == "اكساء") {
                results = all_claddingOrdersList[curruntindex];
                emit(ChangeIndexBarState());
                return results;
              } else {
                if (type == "تعديل عقار") {
                  results = all_editePropertyOrdersList[curruntindex];
                  emit(ChangeIndexBarState());
                  return results;
                }
              }
            }
          }
        }
      }
    }
  }

  //referesh
  Future<void> refreshAddCategoryServiceList(int index) async {
    await Future.delayed(Duration(seconds: 2));
    getAddServicesCategoryOrders(index);
    emit(ReFreashState());
    print("refreashed");
  }

  Future<void> refreshPropertyList(int index) async {
    await Future.delayed(Duration(seconds: 2));
    getMyPropertyOrdersByIndexType(index);
    emit(ReFreashState());
    print("refreashed");
  }

  Future<void> refreshOperationList(int index) async {
    await Future.delayed(Duration(seconds: 2));
    print("index:::::::::::${index}");
    getAllOperationOreders(index);
    emit(ReFreashState());
    print("refreashed");
  }

  Future<void> refreshAddPractitionerOrdersList(int index) async {
    await Future.delayed(Duration(seconds: 2));
    getAddPractitionerOrdersByIndexType(index);
    emit(ReFreashState());
    print("refreashed");
  }

  Future<void> refreshCladdingOrdersList(int index) async {
    await Future.delayed(Duration(seconds: 2));
    getCladdingOrders(index);
    emit(ReFreashState());
    print("refreashed");
  }

  Future<void> refreshEditePractitionerOrdersList(int index) async {
    await Future.delayed(Duration(seconds: 2));
    getEditePractitionerOrders(index);
    emit(ReFreashState());
    print("refreashed");
  }

  //
  // void addOrder(String orderName,BuildContext context){
  //   print("ggggggggggggggggggggg");
  //     if(orders[0]==orderName){
  //       print(orders[0]);
  //       navigateTo(context, Test());
  //     }else {
  //       if(orders[1]==orderName) {
  //         navigateTo(context, AllServices());
  //       }else{
  //         if(orders[2]==orderName) { //شراء خاصة
  //           navigateTo(context, Test());
  //         }else{
  //           if(orders[3]==orderName) {
  //             // navigateTo(context, OrdersCategories());
  //           }else{
  //             if(orders[4]==orderName)
  //               navigateTo(context, Test());
  //           }
  //         }
  //       }
  //     }
  //
  //
  //
  //
  // }

//////////////////////Screen Widgets//////////////////////////////

  Widget chooseWidget(String type, context, item, deviceInfo) {
    if (type == "information") {
      print("information");
      return INFORMATION(context, item, deviceInfo);
    } else {
      print("add_photo");
      if (type == "add_photo") {
        return ADDPHOTO(context, item, deviceInfo);
      } else
        print("delete");
      return DELETEPHOTO(context, item, deviceInfo);
    }
  }

  // Widget INFORMATION(context,item,deviceInfo){
  //   return  PractitionerDetailesContainer(
  //    widget : SizedBox(
  //       width: deviceInfo.screenWidth,
  //       height: deviceInfo.screenHeight!/1.7,
  //       child:  Directionality(
  //         textDirection: TextDirection.rtl,
  //         child: ListView.builder(
  //             scrollDirection:Axis.vertical ,
  //             itemCount:  item.newData!.length,
  //             itemBuilder:(BuildContext context, int index){
  //               if(item.newData![index]['list']!=null&&item.newData![index]['list']==0) {
  //                 return Padding(
  //                    padding: const EdgeInsets.all(8.0),
  //                    child: MyRow(text_1:  item.newData![index]['key'],text_2:  item.newData![index]['value'],),
  //                  );
  //               }
  //               return Padding(
  //                 padding: const EdgeInsets.all(8.0),
  //                 child: Column(
  //                   children: [
  //                     Text(item.newData![index]['key'],style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.myBlue,fontSize:22.sp)),
  //                 SizedBox(
  //                   width: deviceInfo.screenWidth,
  //                   height: deviceInfo.screenHeight!/5,
  //                   child:  Directionality(
  //                     textDirection: TextDirection.rtl,
  //                     child: ListView.builder(
  //                         scrollDirection:Axis.vertical ,
  //                         itemCount:  item.newData!.length,
  //                         itemBuilder:(BuildContext context, int index1){
  //                           return Padding(
  //                             padding: const EdgeInsets.all(8.0),
  //                             child:Column(
  //                               children: [
  //                                 Padding(
  //                                   padding: const EdgeInsets.only(left: 20,right: 20,),
  //                                   child: Text( item.newData![index]['value'][index1],
  //                                     style: TextStyle(color: AppColors.myBlue,
  //                                         fontSize:deviceInfo.screenWidth!/20,
  //                                         // fontWeight: FontWeight.bold
  //                                     ),),
  //                                 ),
  //                               ],
  //                             ),
  //                           );
  //                         }
  //                     ),
  //                   ),
  //                 ),
  //                   ],
  //                 )
  //               );
  //             }
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget INFORMATION(context, item, deviceInfo) {
    return PractitionerDetailesContainer(
      widget: SizedBox(
        width: deviceInfo.screenWidth,
        height: deviceInfo.screenHeight! / 1.7,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: item.newData!.length,
              itemBuilder: (BuildContext context, int index) {
                print(
                    "item.newData![index]['list'] ${item.newData![index]['is_list']}");
                if (item.newData![index]['is_list'] != null &&
                    item.newData![index]['is_list'] == 0) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: MyRow(
                      text_1: item.newData![index]['key'],
                      text_2: item.newData![index]['value'],
                    ),
                  );
                }
                return Padding(
                    padding: const EdgeInsets.only(left: 8.0, right: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.newData![index]['key'],
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.myBlue,
                                fontSize: 22.sp)),
                        SizedBox(
                          width: deviceInfo.screenWidth,
                          height: deviceInfo.screenHeight! / 9.h,
                          child: Directionality(
                            textDirection: TextDirection.rtl,
                            child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: item.newData![index]['value'].length,
                                itemBuilder:
                                    (BuildContext context, int index1) {
                                  return Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 20,
                                            right: 20,
                                          ),
                                          child: Text(
                                            item.newData![index]['value']
                                                [index1],
                                            style: TextStyle(
                                              color: AppColors.myBlue,
                                              fontSize:
                                                  deviceInfo.screenWidth! / 20,
                                              // fontWeight: FontWeight.bold
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                          ),
                        ),
                      ],
                    ));
              }),
        ),
      ),
    );
  }

  Widget ADDPHOTO(context, item, deviceInfo) {
    return SizedBox(
      width: deviceInfo.screenWidth,
      height: deviceInfo.screenHeight! / 1.7,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView.builder(
            scrollDirection: Axis.vertical,
            itemCount: item.newData!.length,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 20,
                        right: 20,
                      ),
                      child: Text(
                        item.newData![index]['key'],
                        style: TextStyle(
                            color: AppColors.myBlue,
                            fontSize: deviceInfo.screenWidth! / 20,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    SizedBox(
                      width: deviceInfo.screenWidth,
                      height: deviceInfo.screenHeight! / 4,
                      child: Directionality(
                        textDirection: TextDirection.rtl,
                        child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: item.newData![index]['value'].length,
                            itemBuilder: (BuildContext context, int index1) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20)),
                                  width: deviceInfo.localWidth! / 2,
                                  height: deviceInfo.localHeight,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: Image.network(
                                      item.newData![index]['value'][index1],
                                      fit: BoxFit.fill,
                                      loadingBuilder: (BuildContext context,
                                          Widget child,
                                          ImageChunkEvent? loadingProgress) {
                                        if (loadingProgress == null) {
                                          return child; // The image is fully loaded, display it
                                        } else {
                                          return Center(
                                            child: CircularProgressIndicator(
                                              value: loadingProgress
                                                          .expectedTotalBytes !=
                                                      null
                                                  ? loadingProgress
                                                          .cumulativeBytesLoaded /
                                                      loadingProgress
                                                          .expectedTotalBytes!
                                                  : null,
                                            ),
                                          );
                                        }
                                      },
                                      errorBuilder: (BuildContext context,
                                          Object error,
                                          StackTrace? stackTrace) {
                                        return Image.asset(
                                            "assets/images/failimageLoad.PNG"); // Display the fallback image in case of error
                                      },
                                    ),
                                  ),
                                ),
                              );
                            }),
                      ),
                    ),
                  ],
                ),
              );
            }),
      ),
    );
  }

  Widget DELETEPHOTO(context, item, deviceInfo) {
    return SizedBox(
      width: deviceInfo.screenWidth,
      height: deviceInfo.screenHeight! / 1.7,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: 20,
                  right: 20,
                ),
                child: Text(
                  item.newData!['key'],
                  style: TextStyle(
                      color: AppColors.myBlue,
                      fontSize: deviceInfo.screenWidth! / 20,
                      fontWeight: FontWeight.bold),
                ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  item.newData!['value'],
                  fit: BoxFit.fill,
                  loadingBuilder: (BuildContext context, Widget child,
                      ImageChunkEvent? loadingProgress) {
                    if (loadingProgress == null) {
                      return child; // The image is fully loaded, display it
                    } else {
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    }
                  },
                  errorBuilder: (BuildContext context, Object error,
                      StackTrace? stackTrace) {
                    return Image.asset(
                        "assets/images/failimageLoad.PNG"); // Display the fallback image in case of error
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
