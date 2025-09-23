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
import 'propertyOrder/orders.dart';

class SecondaryOrdersCategories extends StatelessWidget {
  var secondaryList;

  SecondaryOrdersCategories({this.secondaryList, key});

  // final GlobalKey<ScaffoldState> ordersscaffoldKey1 = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(
            alignment: Alignment.topRight,
            child: Text(
              "الطلبات",
            )),
        leading: BackArrowIcon(context),
      ),
      body: body(secondaryList),
    );
  }
}

Widget body(secondaryList) {
  return SingleChildScrollView(
    scrollDirection: Axis.vertical,
    child: InfoWidget(
      builder: (context, deviceInfo) {
        return BlocProvider(
          create: (BuildContext context) => OrderCubit(),
          child: BlocBuilder<OrderCubit, OrderState>(
            builder: (context, state) {
              var cubit = OrderCubit.get(context);
              return SizedBox(
                width: deviceInfo.screenWidth,
                height: deviceInfo.screenHeight! / 1.1,
                child: Conditional.single(
                  context: context,
                  conditionBuilder: (context) => secondaryList != null,
                  widgetBuilder: (context) => ListView.separated(
                    itemCount: secondaryList.length,
                    itemBuilder: (context, index) => orderItem(
                        context, index, secondaryList, cubit, deviceInfo),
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

Widget orderItem(context, int index, secondaryList, cubit, deviceInfo) =>
    MyContainer(
      widget: Text(
        secondaryList[index].type,
        style: TextStyle(
            color: AppColors.myBlue,
            fontWeight: FontWeight.bold,
            fontSize: deviceInfo.screenWidth / 17.sp),
      ),
      ontap: () {
        print(secondaryList[index].type);
        print(secondaryList[index].id);
        cubit.moveToOrdersSecreens(
            context, secondaryList[index].type, secondaryList[index].id);
        // navigateTo(context, PropertyOrders(ScreenName:secondaryList[index].type,index: index+1,));
      },
    );
