import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../Bussnies_logic_layer/myOrder/cubit.dart';
import '../../../../Bussnies_logic_layer/myOrder/states.dart';
import '../../../../constants/colors.dart';
import '../../../../constants/icons.dart';
import '../../../../data_layer/models/profile/myOrderById_model.dart';
import '../../../../responsive_ui/ui_component/info_widget.dart';
import '../../../component/floatingActionButton.dart';
import '../../../component/myContainer.dart';
import '../../../component/myRow.dart';
import '../../../component/navigat-to.dart';
import '../../myServices/myServicesDetails.dart';
import '../addPractitionerOrder/addPractitionerOrderDetailes.dart';
import '../../profile/orderDetails.dart';
import 'editePropertyOrdersDetaile.dart';

class EditePropertyOrders extends StatelessWidget {
  String? ScreenName;
  int? index;

  EditePropertyOrders({this.ScreenName, this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(alignment: Alignment.topRight, child: Text(ScreenName!)),
        leading: BackArrowIcon(context),
      ),
      floatingActionButton: Floating_ActionButton(OnPressed: () {}),
      body: body(index),
    );
  }
}

Widget body(index) {
  return InfoWidget(builder: (context, deviceInfo) {
    return BlocProvider(
      create: (BuildContext context) =>
          OrderCubit()..getEditePropertyOrders(index),
      child: BlocBuilder<OrderCubit, OrderState>(
        builder: (context, state) {
          var cubit = OrderCubit.get(context);
          return SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: SizedBox(
                    width: deviceInfo.localWidth,
                    height: deviceInfo.localHeight! / 8,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: cubit.orderStateButton(context).length,
                      itemBuilder: (BuildContext context, int index) =>
                          orderType(context, cubit, deviceInfo, index),
                    ),
                  ),
                ),
                Conditional.single(
                  context: context,
                  conditionBuilder: (context) =>
                      cubit.editPropertyModel != null,
                  widgetBuilder: (context) => Conditional.single(
                    context: context,
                    conditionBuilder: (context) => cubit.results!.length != 0,
                    widgetBuilder: (context) => SizedBox(
                      width: deviceInfo.screenWidth,
                      height: deviceInfo.screenHeight! / 1.4.h,
                      child: RefreshIndicator(
                        onRefresh: () => cubit.refreshCladdingOrdersList(index),
                        child: ListView.separated(
                          itemBuilder: (context, index) =>
                              orderItem(context, cubit, deviceInfo, index),
                          separatorBuilder: (context, index) => SizedBox(
                            height: 10,
                          ),
                          itemCount: cubit.results!.length,
                        ),
                      ),
                    ),
                    fallbackBuilder: (context) => SizedBox(
                      width: deviceInfo.screenWidth,
                      height: deviceInfo.screenHeight! / 1.4,
                      child: Center(
                        child: Text(
                          "لايوجد طلبات من هذا النوع  \n يمكنك اضافة طلب من ايقونة\n الاضافة الموجودة بالاسفل  ",
                          style: TextStyle(
                              color: AppColors.myBlue,
                              fontSize: deviceInfo.screenWidth! / 20),
                        ),
                      ),
                    ),
                  ),
                  fallbackBuilder: (context) => SizedBox(
                    width: deviceInfo.screenWidth,
                    height: deviceInfo.screenHeight! / 1.4,
                    child: Center(
                        child: Center(
                            child: CircularProgressIndicator(
                      color: AppColors.myGreen,
                    ))),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  });
}

Widget orderType(
  context,
  cubit,
  deviceInfo,
  index,
) =>
    Padding(
      padding: const EdgeInsets.only(top: 5, bottom: 5),
      child: MyContainer(
        width: deviceInfo.localWidth / 6,
        height: deviceInfo.localHeight / 6,
        widget: Center(
          child: cubit.orderStateButton(context)[index],
        ),
        ontap: () {
          // TextColor=cubit.ChangeTextColor(index);
          print("index${index}");
          cubit.results = cubit.ChangeIndexOrdersState(index, "تعديل عقار");
        },
      ),
    );

Widget orderItem(context, cubit, deviceInfo, index) => MyContainer(
      height: deviceInfo.screenHeight / 5.h,
      ontap: () {
        navigateTo(
            context,
            EditePropertyOrdersDetails(
              orderindex: index,
              item: cubit.results[index],
            ));
        // navigateTo(context, MyServiceDetails(curruntindex: 2,model:cubit.results[index],));
      },
      widget: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        textDirection: TextDirection.rtl,
        children: [
          MyRow(
            text_1: ":رقم الطلب",
            text_2: "${index + 1}",
          ),
          MyRow(
            text_1: ":الرقم التسلسلي",
            text_2: cubit.results[index].serialNumber,
          ),

          // Conditional.single(
          //   context: context,
          //   conditionBuilder: (context)=>cubit.results[index]!=0,
          //   widgetBuilder: (context)=> Row(
          //     textDirection: TextDirection.rtl,
          //     children: [
          //       MyRow(text_1: ":تاريخ الطلب", text_2: cubit.results[index].acceptDate),
          //     ],),
          //   fallbackBuilder: (context)=>Text(""),
          // ),
        ],
      ),
    );
