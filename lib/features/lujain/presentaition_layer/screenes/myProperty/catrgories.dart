import 'package:aqar/features/lujain/presentaition_layer/component/myContainer.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/my_scaffold.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/navigat-to.dart';
import 'package:aqar/features/lujain/responsive_ui/ui_component/info_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';

import '../../../Bussnies_logic_layer/myOrder/cubit.dart';
import '../../../Bussnies_logic_layer/myOrder/states.dart';
import '../../../constants/colors.dart';
import '../../../constants/icons.dart';

// import '../myOrders/orders.dart';
import 'my_property.dart';

class PropertyOrdersCategoriesInMyProperty extends StatelessWidget {
  PropertyOrdersCategoriesInMyProperty({key});

  final GlobalKey<FormState> ordersscaffoldKey1 = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: ordersscaffoldKey1,
      child: Scaffold(
        appBar: AppBar(
          title: Align(
              alignment: Alignment.topRight, child: Text(" تصنيفات العقارات")),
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
                    itemCount: cubit.ordersCategoriseModel!
                        .allTypePublication[0].types.length,
                    itemBuilder: (context, index) =>
                        orderItem(context, index, cubit, deviceInfo),
                    separatorBuilder: (context, index) => SizedBox(
                      height: 0,
                    ),
                  ),
                  fallbackBuilder: (context) => Center(
                      child: Center(
                          child: CircularProgressIndicator(
                    color: AppColors.myGreen,
                  ))),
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
        cubit.ordersCategoriseModel.allTypePublication[0].types[index].type,
        style: TextStyle(
            color: AppColors.myBlue,
            fontWeight: FontWeight.bold,
            fontSize: deviceInfo.screenWidth / 17),
      ),

      // icon: Icon(Icons.payment),
      ontap: () {
        print("indexxxx${index}");
        // cubit.results?.clear();
        // cubit.results=cubit.ChangeIndexOrdersState(0,"عقارات");
        navigateTo(
            context,
            MyProperty(
              index: index,
            ));
      },
    );
