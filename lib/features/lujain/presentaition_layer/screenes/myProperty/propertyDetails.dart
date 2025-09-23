import 'package:aqar/features/lujain/Bussnies_logic_layer/deleteEnableDisable/cubit.dart';
import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/myContainer.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/my_scaffold.dart';
import 'package:aqar/features/lujain/responsive_ui/ui_component/info_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../Bussnies_logic_layer/deleteEnableDisable/states.dart';
import '../../../constants/icons.dart';

// import '../../../data_layer/models/test/property.dart';
import '../../../constants/letters.dart';
import '../../component/myOrderAndMyActiveService.dart';
import '../../component/myRow.dart';
import '../../component/practitionerDetailesContainer.dart';
import '../../component/showDialog.dart';

class PropertyDetails extends StatelessWidget {
  var cubit;
  var item;
  int? index;
  int? curruntIndex;

  PropertyDetails({this.item, this.cubit, this.index, this.curruntIndex});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Align(alignment: Alignment.topRight, child: Text("تفاصيل العقار")),
        leading: BackArrowIcon(context),
      ),
      body: body(item, cubit, index, curruntIndex),
    );
  }
}

Widget body(item, cubit, index, curruntIndex) {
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
          } else {
            if (state is SuccessEnableState) {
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
            } else {
              if (state is SuccessDisableState) {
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
            }
          }
        },
        builder: (context, state) {
          var deleteenabledisableCubit = DeleteEnableDisableCubit.get(context);
          return SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                SizedBox(
                  width: deviceInfo.screenWidth,
                  height: deviceInfo.screenHeight! / 4.h,
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: item.propertyImages.length,
                        itemBuilder: (BuildContext context, int index) {
                          print(item.propertyImages[index].url);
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
                                  item.propertyImages[index].url,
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
                PractitionerDetailesContainer(
                  widget: SizedBox(
                    width: deviceInfo.screenWidth,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Padding(
                            padding: const EdgeInsets.only(right: 8.0, left: 8),
                            child: MyRow(
                              text_1: ':رقم العقار ',
                              text_2: item.serialNumber.toString(),
                            )),
                        Padding(
                            padding: const EdgeInsets.only(right: 8.0, left: 8),
                            child: MyRow(
                              text_1: ':نوع الملكية',
                              text_2: item.typeOwner.type,
                            )),
                        Padding(
                            padding: const EdgeInsets.only(right: 8, left: 8),
                            child: MyRow(
                              text_1: ':مستوى الاكساء',
                              text_2: item.claddingLevel.name,
                            )),
                        Padding(
                            padding: const EdgeInsets.only(right: 8, left: 8),
                            child: MyRow(
                              text_1: ':السعر ',
                              text_2: item.price.toString(),
                            )),
                        Padding(
                            padding: const EdgeInsets.only(right: 8, left: 8),
                            child: MyRow(
                              text_1: ':نوع العقار ',
                              text_2: item.categoryRealEstateType.type,
                            )),
                        Conditional.single(
                          context: context,
                          conditionBuilder: (context) => item.room.length != 0,
                          widgetBuilder: (context) => SizedBox(
                            height: deviceInfo.localHeight! / 4.h,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Padding(
                                    padding: const EdgeInsets.only(
                                        right: 8, left: 8),
                                    child: MyRow(
                                      text_1: ':عدد الغرف ',
                                      text_2: item.room.length.toString(),
                                    )),
                                Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: SizedBox(
                                    height: deviceInfo.localHeight! / 6.h,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: item.room.length,
                                      itemBuilder: (BuildContext context,
                                              int index) =>
                                          MyOrderAndMyActiveServiceContainer(
                                        text: item.room[index].type,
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
                              item.direction.length != 0,
                          widgetBuilder: (context) => SizedBox(
                            height: deviceInfo.localHeight! / 4.h,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Padding(
                                    padding: const EdgeInsets.only(
                                        right: 8, left: 8),
                                    child: MyRow(
                                      text_1: ':الاتجاهات ',
                                      text_2: item.direction.length.toString(),
                                    )),
                                Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: SizedBox(
                                    height: deviceInfo.localHeight! / 6.h,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: item.direction.length,
                                      itemBuilder: (BuildContext context,
                                              int index) =>
                                          MyOrderAndMyActiveServiceContainer(
                                        text: item.direction[index].type,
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
                              item.serviceAndVirtues.length != 0,
                          widgetBuilder: (context) => SizedBox(
                            height: deviceInfo.localHeight! / 4.h,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Padding(
                                    padding: const EdgeInsets.only(
                                        right: 8, left: 8),
                                    child: MyRow(
                                      text_1: ':الميزات ',
                                      text_2: item.serviceAndVirtues.length
                                          .toString(),
                                    )),
                                Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: SizedBox(
                                    height: deviceInfo.localHeight! / 6.h,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: item.serviceAndVirtues.length,
                                      itemBuilder: (BuildContext context,
                                              int index) =>
                                          MyOrderAndMyActiveServiceContainer(
                                        text:
                                            item.serviceAndVirtues[index].type,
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
                                  title: deletePropertyMessage,
                                  blueButtonTitle: "اغلاق",
                                  greenButtonTitle: "حذف",
                                  greenButtonFunction: () {
                                    deleteenabledisableCubit
                                        .deleteMyProperty(item.id);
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
                          // اللنتقال لواجهة تعديل مقدم الخدمة مع تعبئة الحقول
                        },
                        icon: Icon(Icons.edit),
                        color: AppColors.myBlue,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: IconButton(
                        onPressed: () {
                          if (curruntIndex == 0) {
                            showDialog<bool>(
                                context: context,
                                builder: (context) {
                                  return CustomDialog(
                                    title: disablePropertyMessage,
                                    blueButtonTitle: "اغلاق",
                                    greenButtonTitle: "تعطيل",
                                    greenButtonFunction: () {
                                      deleteenabledisableCubit
                                          .disableMyProperty(item.id);
                                    },
                                    blueButtonFunction: () {
                                      Navigator.of(context).pop();
                                    },
                                  );
                                });
                          } else {
                            if (curruntIndex == 1) {
                              showDialog<bool>(
                                  context: context,
                                  builder: (context) {
                                    return CustomDialog(
                                      title: enablePropertyMessage,
                                      blueButtonTitle: "اغلاق",
                                      greenButtonTitle: "تفعيل",
                                      greenButtonFunction: () {
                                        deleteenabledisableCubit
                                            .enableMyProperty(item.id);
                                        // Navigator.of(context).pop();
                                      },
                                      blueButtonFunction: () {
                                        Navigator.of(context).pop();
                                      },
                                    );
                                  });
                            } else {
                              showDialog<bool>(
                                  context: context,
                                  builder: (context) {
                                    return CustomDialog(
                                      title: Text(
                                          "لا يمكنك تعطيل او تفعيل عقار تمت عمليته الرئيسية "),
                                      blueButtonTitle: "اغلاق",
                                      greenButtonTitle: "تفعيل",
                                      greenButtonFunction: () {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                                "لا يمكنك تعطيل او تفعيل عقار تمت عمليته الرئيسية "),
                                            duration: Duration(seconds: 3),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                        Navigator.of(context).pop();
                                      },
                                      blueButtonFunction: () {
                                        Navigator.of(context).pop();
                                      },
                                    );
                                  });
                            }
                          }
                        },
                        icon: Icon(Icons.offline_bolt),
                        color: AppColors.myBlue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  });
}
