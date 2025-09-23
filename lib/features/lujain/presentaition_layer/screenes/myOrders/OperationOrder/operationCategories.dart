import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Bussnies_logic_layer/myOrder/cubit.dart';
import '../../../../Bussnies_logic_layer/myOrder/states.dart';
import '../../../../constants/colors.dart';
import '../../../../constants/icons.dart';
import '../../../../responsive_ui/ui_component/info_widget.dart';
import '../../../component/myContainer.dart';
import '../../../component/navigat-to.dart';
import 'operationOrders.dart';
import '../propertyOrder/orders.dart';

class OperationCategories extends StatelessWidget {
  OperationCategories({key});

  final GlobalKey<ScaffoldState> ordersscaffoldKey1 =
      GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(
            alignment: Alignment.topRight,
            child: Text(
              " طلبات",
            )),
        leading: BackArrowIcon(context),
      ),
      body: body(),
    );
  }
}

Widget body() {
  return SingleChildScrollView(
    scrollDirection: Axis.vertical,
    child: InfoWidget(
      builder: (context, deviceInfo) {
        return BlocProvider(
          create: (BuildContext context) =>
              OrderCubit()..getAllOperationOrdersCategories(),
          child: BlocBuilder<OrderCubit, OrderState>(
            builder: (context, state) {
              var cubit = OrderCubit.get(context);
              return SizedBox(
                width: deviceInfo.screenWidth,
                height: deviceInfo.screenHeight! / 1.1,
                child: Conditional.single(
                  context: context,
                  conditionBuilder: (context) =>
                      cubit.ordersCategoriseModel != null,
                  widgetBuilder: (context) => ListView.separated(
                    itemCount:
                        cubit.ordersCategoriseModel!.allTypePublication.length,
                    itemBuilder: (context, index) =>
                        orderItem(context, index, cubit, deviceInfo),
                    separatorBuilder: (context, index) => SizedBox(
                      height: 0,
                    ),
                  ),
                  fallbackBuilder: (context) => SizedBox(
                    width: deviceInfo.screenWidth,
                    height: deviceInfo.screenHeight! / 1.4.h,
                    child: Center(
                        child: Center(
                            child: CircularProgressIndicator(
                      color: AppColors.myGreen,
                    ))),
                  ),
                ),
              );
            },
          ),
        );
      },
    ),
  );
}

Widget orderItem(context, int index, cubit, deviceInfo) => MyContainer(
      widget: Text(
        cubit.ordersCategoriseModel.allTypePublication[index].type,
        style: TextStyle(
            color: AppColors.myBlue,
            fontWeight: FontWeight.bold,
            fontSize: deviceInfo.screenWidth / 17),
      ),

      // icon: Icon(Icons.payment),
      ontap: () {
        print("indexxxx${index}");
        // print("cubit.orders[index]${cubit.orders[index]}");
        // cubit.results?.clear();
        // cubit.results=cubit.ChangeIndexOrdersState(0,"عقارات");
        navigateTo(
            context,
            OperationOrders(
              ScreenName: cubit.operationModel.requests.type.type.toString(),
              my_index: index + 1,
            ));
      },
    );
