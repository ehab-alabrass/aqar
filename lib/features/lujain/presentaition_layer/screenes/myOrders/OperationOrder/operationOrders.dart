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
import '../../../component/practitionerDetailesContainer.dart';
import '../propertyOrder/mypropertyordersDetailes.dart';
import 'operationOrdersDetailes.dart';
import '../../profile/orderDetails.dart';

class OperationOrders extends StatelessWidget {
  String? ScreenName;
  int? my_index;

  OperationOrders({this.ScreenName, this.my_index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(alignment: Alignment.topRight, child: Text(ScreenName!)),
        leading: BackArrowIcon(context),
      ),
      floatingActionButton: Floating_ActionButton(OnPressed: () {}),
      body: body(my_index),
    );
  }
}

Widget body(
  my_index,
) {
  return InfoWidget(builder: (context, deviceInfo) {
    return BlocProvider(
      create: (BuildContext context) =>
          OrderCubit()..getAllOperationOreders(my_index),
      child: BlocBuilder<OrderCubit, OrderState>(
        builder: (context, state) {
          print("ppp");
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
                  conditionBuilder: (context) => cubit.operationModel != null,
                  widgetBuilder: (context) => Conditional.single(
                    context: context,
                    conditionBuilder: (context) => cubit.results!.isNotEmpty,
                    widgetBuilder: (context) => SizedBox(
                      width: deviceInfo.screenWidth,
                      height: deviceInfo.screenHeight! / 1.4.h,
                      child: RefreshIndicator(
                        onRefresh: () => cubit.refreshOperationList(my_index),
                        child: ListView.separated(
                          itemBuilder: (context, index) => orderItem(
                              context, cubit, deviceInfo, index, my_index),
                          separatorBuilder: (context, index) =>
                              10.verticalSpace,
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
                    height: deviceInfo.screenHeight! / 1.4.h,
                    child: Center(
                      child: CircularProgressIndicator(
                        color: AppColors.myGreen,
                      ),
                    ),
                  ),
                )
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
          print("index${index}");
          cubit.results =
              cubit.ChangeIndexOrdersState(index, "شراء و بيع خاص و استئجار");
        },
      ),
    );

Widget orderItem(context, cubit, deviceInfo, index, my_index) =>
    PractitionerDetailesContainer(
      widget: InkWell(
        onTap: () {
          navigateTo(
              context,
              OpertaionOrdersDetails(
                  item: cubit.results[index],
                  index: index,
                  typePublicationId: my_index));
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          textDirection: TextDirection.rtl,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: MyRow(
                text_1: ":رقم الطلب",
                text_2: "${index + 1}",
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: MyRow(
                text_1: ":نوع الطلب",
                text_2: cubit.results[index].publication.type,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: MyRow(
                text_1: ":تاريخ الطلب",
                text_2: cubit.results[index].serialNumber,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: MyRow(
                text_1: ":الوصف",
                text_2: cubit.results[index].description,
              ),
            ),
          ],
        ),
      ),
    );
