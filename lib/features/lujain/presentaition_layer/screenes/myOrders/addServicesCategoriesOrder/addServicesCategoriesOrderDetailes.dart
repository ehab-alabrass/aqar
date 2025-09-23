import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../Bussnies_logic_layer/deleteEnableDisable/cubit.dart';
import '../../../../Bussnies_logic_layer/deleteEnableDisable/states.dart';
import '../../../../constants/colors.dart';
import '../../../../constants/icons.dart';
import '../../../../constants/letters.dart';
import '../../../../responsive_ui/ui_component/info_widget.dart';
import '../../../component/addServiceDialog.dart';
import '../../../component/myContainer.dart';
import '../../../component/myRow.dart';
import '../../../component/practitionerDetailesContainer.dart';
import '../../../component/showDialog.dart';

class AddServicesCategoriesOrdersDetailes extends StatelessWidget {
  int? orderindex;
  var item;
  int? curruntIndex;
  int? typePublicationId;

  AddServicesCategoriesOrdersDetailes(
      {this.orderindex, this.item, this.curruntIndex, this.typePublicationId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(
            alignment: Alignment.topRight,
            child: Text("تفاصيل الطلب رقم${orderindex! + 1} ")),
        leading: BackArrowIcon(context),
      ),
      body: body(item, orderindex, curruntIndex, typePublicationId),
    );
  }
}

Widget body(item, orderindex, curruntIndex, typePublicationId) {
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
            if (state is SuccessEditeState) {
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
        },
        builder: (context, state) {
          var cubit = DeleteEnableDisableCubit.get(context);

          return Column(
            children: [
              PractitionerDetailesContainer(
                widget: SizedBox(
                  width: deviceInfo.screenWidth,
                  child: Column(
                    textDirection: TextDirection.rtl,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyRow(
                          text_1: " :اسم فئة الخدمة",
                          text_2: item.categoryName),
                      MyRow(text_1: " :وصف الخدمة ", text_2: item.description),

                      // Row(
                      //   textDirection: TextDirection.rtl,
                      //   children: [
                      //     Text(" :تاريخ الطلب", style: TextStyle(
                      //         color: AppColors.myBlue,
                      //         fontWeight: FontWeight.bold,
                      //         fontSize: deviceInfo.screenWidth!/17),),
                      //     Text(item.acceptDate, style: TextStyle(
                      //         color: AppColors.myBlue,
                      //         fontWeight: FontWeight.bold,
                      //         fontSize: deviceInfo.screenWidth!/17),),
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
                        print("item.id${item.id}");
                        addServiceDialog(context, item.id, item.categoryName,
                            item.description);
                      },
                      icon: Icon(Icons.edit),
                      color: AppColors.myBlue,
                    ),
                  ),
                ],
              )
            ],
          );
        },
      ),
    );
  });
}
