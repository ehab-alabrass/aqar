import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../Bussnies_logic_layer/myOrder/cubit.dart';
import '../../../Bussnies_logic_layer/myOrder/states.dart';
import '../../../constants/colors.dart';
import '../../../constants/icons.dart';
import '../../../responsive_ui/ui_component/info_widget.dart';
import '../../component/myContainer.dart';
import 'addPractitionerOrder/addPractitionerOrders.dart';
import 'claddingOrder/claddingOrders.dart';
import 'claddingOrder/cladingOrdersDetailes.dart';
import 'editePractitionerOrder/editePractitionerOrders.dart';
import 'OperationOrder/operationCategories.dart';
import 'propertyOrder/orders.dart';

class OrdersCategories extends StatelessWidget {
  OrdersCategories({key});

  final GlobalKey<FormState> ordersscaffoldKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: ordersscaffoldKey,
      child: Scaffold(
        appBar: AppBar(
          title: Align(alignment: Alignment.topRight, child: Text("الطلبات")),
          leading: BackArrowIcon(context),
        ),
        body: body(),
      ),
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
              OrderCubit()..getAllOredersCategories(),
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
                    itemCount: cubit.orders.length,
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
        cubit.orders[index],
        style: TextStyle(
            color: AppColors.myBlue,
            fontWeight: FontWeight.bold,
            fontSize: deviceInfo.screenWidth / 17),
      ),
      ontap: () {
        cubit.moveToSecondaryOrdersCategories(
            context, cubit.orders[index], cubit.ordersCategoriseModel!);
      },
    );
