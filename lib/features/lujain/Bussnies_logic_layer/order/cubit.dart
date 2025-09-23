import 'package:aqar/features/lujain/Bussnies_logic_layer/order/states.dart';
import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/navigat-to.dart';
import 'package:aqar/features/lujain/presentaition_layer/screenes/services/all_services.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data_layer/models/myOrders/addPractitionerOrders_model.dart';
import '../../data_layer/models/myOrders/addServicesCategoriesOrders_model.dart';
import '../../data_layer/models/myOrders/editePractitionerOrders_model.dart';
import '../../data_layer/models/myOrders/ordersCategorices_model.dart';
import '../../data_layer/models/myOrders/propertyOrders_model.dart';
import '../../data_layer/repositories/myorders.dart';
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

  AddPractitionerOrdersModel? addPractitionerOrdersModel;
  List<AcceptableA> addPractitionerOrdersAcceptList = [];
  List<dynamic> addPractitionerOrdersWaitingList = [];
  List<dynamic> addPractitionerOrdersUnAcceptableLis = [];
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
        ordersCategoriseModel!.allTypePublication[0].types,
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
              fontSize: MediaQuery.of(context).size.width / 19),
        ),
        Text(
          "مرفوض",
          style: TextStyle(
              color: defuletTextColor,
              fontWeight: FontWeight.bold,
              fontSize: MediaQuery.of(context).size.width / 19),
        ),
        Text(
          "معلق",
          style: TextStyle(
              color: defuletTextColor,
              fontWeight: FontWeight.bold,
              fontSize: MediaQuery.of(context).size.width / 19),
        ),
      ];

  getcurruntIndex() {
    return curruntindex;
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
          }
        }
      }
    }
  }

  Color ChangeTextColor(int index) {
    curruntindex = index;
    return AppColors.myGreen;
  }

  void addOrder(String orderName, BuildContext context) {
    print("ggggggggggggggggggggg");
    if (orders[0] == orderName) {
      print(orders[0]);
      navigateTo(context, Test());
    } else {
      if (orders[1] == orderName) {
        navigateTo(context, AllServices());
      } else {
        if (orders[2] == orderName) {
          //شراء خاصة
          navigateTo(context, Test());
        } else {
          if (orders[3] == orderName) {
            // navigateTo(context, OrdersCategories());
          } else {
            if (orders[4] == orderName) navigateTo(context, Test());
          }
        }
      }
    }
  }
}
