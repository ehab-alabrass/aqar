import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';

import '../../../../Bussnies_logic_layer/deleteEnableDisable/cubit.dart';
import '../../../../Bussnies_logic_layer/deleteEnableDisable/states.dart';
import '../../../../constants/colors.dart';
import '../../../../constants/icons.dart';
import '../../../../constants/letters.dart';
import '../../../../responsive_ui/ui_component/info_widget.dart';
import '../../../component/myContainer.dart';
import '../../../component/myRow.dart';
import '../../../component/navigat-to.dart';
import '../../../component/practitionerDetailesContainer.dart';
import '../../../component/showDialog.dart';
import 'editePractitionerOrders.dart';

class AddPractitionOrderDetailese extends StatelessWidget {
  int? orderindex;
  var itme;
  int? typePublicationId;

  AddPractitionOrderDetailese(
      {this.orderindex, this.itme, this.typePublicationId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(
            alignment: Alignment.topRight,
            child: Text("تفاصيل الطلب رقم${orderindex! + 1} ")),
        leading: BackArrowIcon(context),
      ),
      body: body(itme, typePublicationId),
    );
  }
}

Widget body(item, typePublicationId) {
  return InfoWidget(builder: (context, deviceInfo) {
    return BlocProvider(
      create: (BuildContext context) => DeleteEnableDisableCubit(),
      child: BlocConsumer<DeleteEnableDisableCubit, DeleteEnableDisableState>(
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
            } else {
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
        },
        builder: (context, state) {
          var cubit = DeleteEnableDisableCubit.get(context);
          return SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                SizedBox(
                  width: deviceInfo.screenWidth,
                  child: PractitionerDetailesContainer(
                    widget: Column(
                      textDirection: TextDirection.rtl,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyRow(
                          text_1: " :اسم الخدمة",
                          text_2: item.serviceProvider.categoryService.name,
                        ),

                        MyRow(
                          text_1: " :الاسم",
                          text_2: item.serviceProvider.name,
                        ),
                        MyRow(
                          text_1: " :رقم الهاتف",
                          text_2: item.serviceProvider.contactInformation[0]
                              .mobileNumber,
                        ),

                        // Row(
                        //   textDirection: TextDirection.rtl,
                        //   children: [
                        //     Text(" :تاريخ الانضمام", style: TextStyle(
                        //         color: AppColors.myBlue,
                        //         fontWeight: FontWeight.bold,
                        //         fontSize: deviceInfo.screenWidth/17),),
                        //     Text("${cubit.profileinfomodel.user.myServices[serviceindex].acceptDate}", style: TextStyle(
                        //         color: AppColors.myBlue,
                        //         fontWeight: FontWeight.bold,
                        //         fontSize: deviceInfo.screenWidth/17),),
                        //   ],
                        // ),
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
                              });
                        },
                        icon: Icon(Icons.delete),
                        color: AppColors.myBlue,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: IconButton(
                        onPressed: () {
                          navigateTo(context, EditePractitionerOrders());
                        },
                        icon: Icon(Icons.edit),
                        color: AppColors.myBlue,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 20,
                    right: 20,
                  ),
                  child: Text(
                    "معرض الأعمال",
                    style: TextStyle(
                        color: AppColors.myBlue,
                        fontSize: deviceInfo.screenWidth! / 20,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Conditional.single(
                  context: context,
                  conditionBuilder: (context) =>
                      item.serviceProvider.business.length != 0,
                  widgetBuilder: (context) => SizedBox(
                    width: deviceInfo.screenWidth,
                    height: deviceInfo.screenHeight! / 4,
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: item.serviceProvider.business.length,
                          itemBuilder: (BuildContext context, int index) {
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
                                    item.serviceProvider.business[index].url,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                            );
                          }),
                    ),
                  ),
                  fallbackBuilder: (context) => Text(
                    "لا يوجد",
                    style: TextStyle(
                        color: Colors.grey,
                        fontSize: deviceInfo.screenWidth! / 20,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 20,
                    right: 20,
                  ),
                  child: Text(
                    "اوراق الثبوتية",
                    style: TextStyle(
                        color: AppColors.myBlue,
                        fontSize: deviceInfo.screenWidth! / 20,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Conditional.single(
                  context: context,
                  conditionBuilder: (context) =>
                      item.serviceProvider.identyfiePaper.length != 0,
                  widgetBuilder: (context) => SizedBox(
                    width: deviceInfo.screenWidth,
                    height: deviceInfo.screenHeight! / 4,
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: item.serviceProvider.identyfiePaper.length,
                          itemBuilder: (BuildContext context, int index) {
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
                                    item.serviceProvider.identyfiePaper[index]
                                        .url,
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
                                        Object error, StackTrace? stackTrace) {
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
                  fallbackBuilder: (context) => Text(
                    "لا يوجد",
                    style: TextStyle(
                        color: Colors.grey,
                        fontSize: deviceInfo.screenWidth! / 20,
                        fontWeight: FontWeight.bold),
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
