import 'package:aqar/features/lujain/presentaition_layer/component/myRow.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../Bussnies_logic_layer/deleteEnableDisable/cubit.dart';
import '../../../Bussnies_logic_layer/deleteEnableDisable/states.dart';
import '../../../constants/colors.dart';
import '../../../constants/icons.dart';
import '../../../constants/letters.dart';
import '../../../responsive_ui/ui_component/info_widget.dart';
import '../../component/practitionerDetailesContainer.dart';
import '../../component/showDialog.dart';

//هي تبع تفاصيل  طلبات العقارات  يلي بالبروفايل

class PropertyOrdersDetails extends StatelessWidget {
  int? orderindex;
  var cubit;

  PropertyOrdersDetails({this.orderindex, this.cubit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(
            alignment: Alignment.topRight,
            child: Text("تفاصيل الطلب رقم${orderindex! + 1} ")),
        leading: BackArrowIcon(context),
      ),
      body: body(cubit, orderindex),
    );
  }
}

Widget body(cubit, orderindex) {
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
          var Dcubit = DeleteEnableDisableCubit.get(context);
          return Column(
            children: [
              SizedBox(
                width: deviceInfo.screenWidth,
                child: PractitionerDetailesContainer(
                  widget: Column(
                    textDirection: TextDirection.rtl,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyRow(
                          text_1: " :نوع الطلب",
                          text_2: cubit
                              .profileinfomodel
                              .user
                              .myRequestsAccepted[orderindex]
                              .typePublication
                              .type),
                      MyRow(
                        text_1: " : حالة الطلب",
                        text_2: "مقبول",
                        // cubit.profileinfomodel!.user.myRequestsAccepted[orderindex].status
                      ),
                      MyRow(
                        text_1: " :تاريخ الطلب",
                        text_2:
                            "${cubit.profileinfomodel.user.myRequestsAccepted[orderindex].acceptDate}",
                        // cubit.profileinfomodel!.user.myRequestsAccepted[orderindex].status
                      ),
                      MyRow(
                        text_1: " :الرقم التسلسلي",
                        text_2:
                            "${cubit.profileinfomodel.user.myRequestsAccepted[orderindex].serialNumber}",
                        // cubit.profileinfomodel!.user.myRequestsAccepted[orderindex].status
                      ),
                      MyRow(
                        text_1: " :سعر العقار",
                        text_2:
                            "${cubit.profileinfomodel.user.myRequestsAccepted[orderindex].property.price}sp",
                        // cubit.profileinfomodel!.user.myRequestsAccepted[orderindex].status
                      ),
                      MyRow(
                        text_1: " : المساحة",
                        text_2:
                            "${cubit.profileinfomodel.user.myRequestsAccepted[orderindex].property.area}",
                        // cubit.profileinfomodel!.user.myRequestsAccepted[orderindex].status
                      ),
                      MyRow(
                        text_1: " : نوع الملكية",
                        text_2:
                            "${cubit.profileinfomodel.user.myRequestsAccepted[orderindex].property.typeOwner.type}",
                        // cubit.profileinfomodel!.user.myRequestsAccepted[orderindex].status
                      ),
                      MyRow(
                        text_1: " : عدد الغرف ",
                        text_2:
                            "${cubit.profileinfomodel.user.myRequestsAccepted[orderindex].property.room.length}",
                        // cubit.profileinfomodel!.user.myRequestsAccepted[orderindex].status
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
                                  Dcubit.deleteMyOrder(
                                    type_publication_id: 9,
                                    //???????true or not
                                    request_id: cubit
                                        .profileinfomodel
                                        .user
                                        .myRequestsAccepted[orderindex]
                                        .typePublication
                                        .id,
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
                        // اللنتقال لواجهة تعديل مقدم الخدمة مع تعبئة الحقول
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
