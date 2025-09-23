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
import '../../../component/addServiceDialog.dart';
import '../../../component/floatingActionButton.dart';
import '../../../component/myContainer.dart';
import '../../../component/myRow.dart';
import '../../../component/navigat-to.dart';
import 'addServicesCategoriesOrderDetailes.dart';

class AddServiceCategoriesOrders extends StatelessWidget {
  String? ScreenName;
  int? my_index;

  AddServiceCategoriesOrders({this.ScreenName, this.my_index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(alignment: Alignment.topRight, child: Text(ScreenName!)),
        leading: BackArrowIcon(context),
      ),
      floatingActionButton: Floating_ActionButton(OnPressed: () {
        addServiceDialog(context, 0, "", "");
      }),
      body: body(my_index),
    );
  }
}

Widget body(my_index) {
  return InfoWidget(builder: (context, deviceInfo) {
    return BlocProvider(
      create: (BuildContext context) =>
          OrderCubit()..getAddServicesCategoryOrders(my_index),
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
                    height: deviceInfo.localHeight! / 8.h,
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
                      cubit.addServicesCategoryOrdersModel != null,
                  widgetBuilder: (context) => Conditional.single(
                    context: context,
                    conditionBuilder: (context) => cubit.results!.length != 0,
                    widgetBuilder: (context) => SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: SizedBox(
                        width: deviceInfo.screenWidth,
                        height: deviceInfo.screenHeight! / 1.4.h,
                        child: RefreshIndicator(
                          onRefresh: () =>
                              cubit.refreshAddCategoryServiceList(my_index),
                          child: ListView.separated(
                            itemBuilder: (context, index) => orderItem(
                                context, cubit, deviceInfo, index, my_index),
                            separatorBuilder: (context, index) => SizedBox(
                              height: 10,
                            ),
                            itemCount: cubit.results!.length,
                          ),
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
                    height: deviceInfo.screenHeight! / 1.4.h,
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
        width: deviceInfo.localWidth / 6.w,
        height: deviceInfo.localHeight / 6.h,
        widget: Center(
          child: cubit.orderStateButton(context)[index],
        ),
        ontap: () {
          // TextColor=cubit.ChangeTextColor(index);
          print("index${index}");
          cubit.results = cubit.ChangeIndexOrdersState(index, "إضافة فئة خدمة");
        },
      ),
    );

Widget orderItem(context, cubit, deviceInfo, index, my_index) => MyContainer(
      height: deviceInfo.screenHeight / 5.h,
      ontap: () {
        int i = cubit.getcurruntIndex();
        navigateTo(
            context,
            AddServicesCategoriesOrdersDetailes(
                orderindex: index,
                item: cubit.results[index],
                curruntIndex: i,
                typePublicationId: my_index));
      },
      widget: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        textDirection: TextDirection.rtl,
        children: [
          MyRow(text_1: ":رقم الطلب", text_2: "${index + 1}"),
          MyRow(
              text_1: ":اسم الفئة ", text_2: cubit.results[index].categoryName),
          MyRow(
              text_1: ":تاريخ الطلب", text_2: cubit.results![index].acceptDate),
        ],
      ),
    );
