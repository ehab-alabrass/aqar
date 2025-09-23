import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../Bussnies_logic_layer/deleteEnableDisable/cubit.dart';
import '../../../../Bussnies_logic_layer/deleteEnableDisable/states.dart';
import '../../../../constants/colors.dart';
import '../../../../constants/icons.dart';
import '../../../../constants/letters.dart';
import '../../../../responsive_ui/ui_component/info_widget.dart';
import '../../../component/myContainer.dart';
import '../../../component/myRow.dart';
import '../../../component/practitionerDetailesContainer.dart';
import '../../../component/showDialog.dart';

class OpertaionOrdersDetails extends StatelessWidget {
  var item;
  int? index;
  int? typePublicationId;

  OpertaionOrdersDetails({this.item, this.index, this.typePublicationId});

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
          return Column(
            children: [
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
                            text_1: " :الرقم التسلسلي",
                            text_2: item.serialNumber,
                          )),
                      Padding(
                          padding: const EdgeInsets.only(right: 8.0, left: 8),
                          child: MyRow(
                            text_1: " : سعر العقار ",
                            text_2: item.property.price.toString(),
                          )),
                      Padding(
                          padding: const EdgeInsets.only(right: 8, left: 8),
                          child: MyRow(
                            text_1: " :المساحة",
                            text_2: item.property.area.toString(),
                          )),
                      Padding(
                          padding: const EdgeInsets.only(right: 8, left: 8),
                          child: MyRow(
                            text_1: " :نوع الملكية",
                            text_2: item.property.typeOwner.type,
                          )),
                      Padding(
                        padding: const EdgeInsets.only(right: 8, left: 8),
                        child: MyRow(
                          text_1: ":الوصف",
                          text_2: item.description,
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
                                    //اتاكدي انو هيك صح او لا
                                    request_id: item.id,
                                  );
                                },
                                blueButtonFunction: () {
                                  Navigator.of(context).pop();
                                },
                              );
                            });
                      },
                      icon: const Icon(Icons.delete),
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
                ],
              ),
            ],
          );
        },
      ),
    );
  });
}
