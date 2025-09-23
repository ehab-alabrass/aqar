import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Bussnies_logic_layer/deleteEnableDisable/cubit.dart';
import '../../../../Bussnies_logic_layer/deleteEnableDisable/states.dart';
import '../../../../constants/colors.dart';
import '../../../../constants/icons.dart';
import '../../../../constants/letters.dart';
import '../../../../responsive_ui/ui_component/info_widget.dart';
import '../../../component/myContainer.dart';
import '../../../component/myOrderAndMyActiveService.dart';
import '../../../component/myRow.dart';
import '../../../component/navigat-to.dart';
import '../../../component/practitionerDetailesContainer.dart';
import '../../../component/showDialog.dart';
import 'editePropertyOrder.dart';

class MyPropertyOrdersDetails extends StatelessWidget {
  var item;
  int ?index;
  int ?typePublicationId;

  MyPropertyOrdersDetails({this.item, this.index, this.typePublicationId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(
            alignment: Alignment.topRight,
            child: Text("تفاصيل الطلب رقم${index! + 1} ")),
        leading: BackArrowIcon(context),
      ),
      body: body(item, index, typePublicationId),
    );
  }
}


Widget body(item, index, typePublicationId) {
  return InfoWidget(
      builder: (context, deviceInfo) {
        return BlocProvider(
          create: (BuildContext context) => DeleteEnableDisableCubit(),
          child: BlocConsumer<DeleteEnableDisableCubit,
              DeleteEnableDisableState>(
            listener: (context, state) {
              if (state is SuccessDeleteState) {
                if (state.deleteEnableDisableModel.status == true) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.deleteEnableDisableModel.msg),
                      duration: Duration(seconds: 3),
                      backgroundColor: Colors.green,
                    ),
                  );
                  Navigator.of(context).pop();
                }
                else {
                  if (state.deleteEnableDisableModel.status == false) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.deleteEnableDisableModel.msg),
                        duration: Duration(seconds: 3),
                        backgroundColor: Colors.red,
                      ),
                    );
                    Navigator.of(context).pop();
                  }
                }
              }
            },
            builder: (context, state) {
              var cubit = DeleteEnableDisableCubit.get(context);
              return SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    PractitionerDetailesContainer(
                      widget: SizedBox(
                        width: deviceInfo.screenWidth,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                                padding: const EdgeInsets.only(
                                    right: 8.0, left: 8),
                                child:
                                MyRow(
                                  text_1: " :الرقم التسلسلي",
                                  text_2: item.serialNumber,)
                            ),
                            Padding(
                                padding: const EdgeInsets.only(
                                    right: 8.0, left: 8),
                                child:
                                MyRow(
                                  text_1: " : سعر العقار ",
                                  text_2: item.property.price.toString(),)
                            ),
                            Padding(
                                padding: const EdgeInsets.only(
                                    right: 8, left: 8),
                                child:
                                MyRow(text_1: " :المساحة",
                                  text_2: item.property.area.toString(),)
                            ),
                            Padding(
                                padding: const EdgeInsets.only(
                                    right: 8, left: 8),
                                child:
                                MyRow(text_1: " :نوع الملكية",
                                  text_2: item.property.typeOwner.type,)
                            ),

                            Conditional.single(
                              context: context,
                              conditionBuilder: (context) =>
                              item.property.room.length != 0,
                              widgetBuilder: (context) =>
                                  SizedBox(
                                    height: deviceInfo.localHeight! / 4.h,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment
                                          .end,
                                      children: [
                                        Padding(
                                            padding: const EdgeInsets.only(
                                                right: 8, left: 8),
                                            child:
                                            MyRow(text_1: ':عدد الغرف ',
                                              text_2: item.property.room.length
                                                  .toString(),)
                                        ),
                                        Directionality(
                                          textDirection: TextDirection.rtl,
                                          child: SizedBox(
                                            height: deviceInfo.localHeight! /
                                                6.h,
                                            child: ListView.builder(
                                              scrollDirection: Axis.horizontal,
                                              itemCount: item.property.room
                                                  .length,
                                              itemBuilder: (
                                                  BuildContext context,
                                                  int index) =>
                                                  MyOrderAndMyActiveServiceContainer(
                                                    text: item.property
                                                        .room[index].type,
                                                    date: "",
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                            ),
                            Conditional.single(
                              context: context,
                              conditionBuilder: (context) =>
                              item.property.direction.length != 0,
                              widgetBuilder: (context) =>
                                  SizedBox(
                                    height: deviceInfo.localHeight! / 4.h,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment
                                          .end,
                                      children: [
                                        Padding(
                                            padding: const EdgeInsets.only(
                                                right: 8, left: 8),
                                            child:
                                            MyRow(text_1: ':الاتجاهات ',
                                              text_2: item.property.direction
                                                  .length.toString(),)
                                        ),
                                        Directionality(
                                          textDirection: TextDirection.rtl,
                                          child: SizedBox(
                                            height: deviceInfo.localHeight! /
                                                6.h,
                                            child: ListView.builder(
                                              scrollDirection: Axis.horizontal,
                                              itemCount: item.property.direction
                                                  .length,
                                              itemBuilder: (
                                                  BuildContext context,
                                                  int index) =>
                                                  MyOrderAndMyActiveServiceContainer(
                                                    text: item.property
                                                        .direction[index].type,
                                                    date: "",
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                            ),
                            Conditional.single(
                              context: context,
                              conditionBuilder: (context) =>
                              item.property.serviceAndVirtues.length != 0,
                              widgetBuilder: (context) =>
                                  SizedBox(
                                    height: deviceInfo.localHeight! / 4.h,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment
                                          .end,
                                      children: [
                                        Padding(
                                            padding: const EdgeInsets.only(
                                                right: 8, left: 8),
                                            child:
                                            MyRow(text_1: ':الميزات ',
                                              text_2: item.property
                                                  .serviceAndVirtues.length
                                                  .toString(),)
                                        ),
                                        Directionality(
                                          textDirection: TextDirection.rtl,
                                          child: SizedBox(
                                            height: deviceInfo.localHeight! /
                                                6.h,
                                            child: ListView.builder(
                                              scrollDirection: Axis.horizontal,
                                              itemCount: item.property
                                                  .serviceAndVirtues.length,
                                              itemBuilder: (
                                                  BuildContext context,
                                                  int index) =>
                                                  MyOrderAndMyActiveServiceContainer(
                                                    text: item.property
                                                        .serviceAndVirtues[index]
                                                        .type,
                                                    date: "",
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: IconButton(
                            onPressed: () {
                              showDialog<bool>(
                                  context: context,
                                  builder: (context) {
                                    return CustomDialog(
                                      title: deleteOrderMessage,
                                      blueButtonTitle: "اغلاق",
                                      greenButtonTitle: "حذف",
                                      greenButtonFunction: () {
                                        cubit.deleteMyOrder(
                                          type_publication_id: typePublicationId,
                                          request_id: item.id,
                                        );
                                      },
                                      blueButtonFunction: () {
                                        Navigator.of(context).pop();
                                      },
                                    );
                                  }
                              );
                            },
                            icon: const Icon(Icons.delete),
                            color: AppColors.myBlue,),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: IconButton(
                            onPressed: () {
                              navigateTo(context, EditePropertyOrder());
                            },
                            icon: Icon(Icons.edit),
                            color: AppColors.myBlue,),
                        ),

                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        );
      }
  );
}