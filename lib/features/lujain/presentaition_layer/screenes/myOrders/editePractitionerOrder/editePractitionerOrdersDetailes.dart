import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Bussnies_logic_layer/deleteEnableDisable/cubit.dart';
import '../../../../Bussnies_logic_layer/deleteEnableDisable/states.dart';
import '../../../../Bussnies_logic_layer/myOrder/cubit.dart';
import '../../../../constants/colors.dart';
import '../../../../constants/icons.dart';
import '../../../../constants/letters.dart';
import '../../../../responsive_ui/ui_component/info_widget.dart';
import '../../../component/myContainer.dart';
import '../../../component/showDialog.dart';

class EditePractitionerOrdersDetails extends StatelessWidget {
  int? index;
  var itme;
  int? typePublicationId;

  EditePractitionerOrdersDetails(
      {this.index, this.itme, this.typePublicationId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(
            alignment: Alignment.topRight,
            child: Text("تفاصيل الطلب رقم${index! + 1} ")),
        leading: BackArrowIcon(context),
      ),
      body: body(itme, typePublicationId),
    );
  }
}

Widget body(item, typePublicationId) {
  return InfoWidget(builder: (context, deviceInfo) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (BuildContext context) => DeleteEnableDisableCubit()),
        BlocProvider(create: (BuildContext context) => OrderCubit()),
      ],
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
          return Column(
            children: [
              OrderCubit.get(context)
                  .chooseWidget(item.typeEdit, context, item, deviceInfo),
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
                        showDialog<bool>(
                            context: context,
                            builder: (context) {
                              return CustomDialog(
                                title: editeOrderMessage,
                                blueButtonTitle: "اغلاق",
                                greenButtonTitle: "تعديل",
                                greenButtonFunction: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("لا يمكنك تعديل طلب تعديل"),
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
// ListView.builder(
// scrollDirection:Axis.horizontal ,
// itemCount:  item.newData!.length,
// itemBuilder:(BuildContext context, int index){
// return Padding(
// padding: const EdgeInsets.all(8.0),
// child: Container(
// decoration: BoxDecoration(
// borderRadius: BorderRadius.circular(20)
// ),
// width: deviceInfo.localWidth!/2,
// height: deviceInfo.localHeight,
// child: ClipRRect(
// borderRadius:BorderRadius.circular(20),
// child: Image.network( item.newData!.identyfiePaper[index].url,
// fit: BoxFit.fill,
// loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
// if (loadingProgress == null) {
// return child; // The image is fully loaded, display it
// } else {
// return Center(
// child: CircularProgressIndicator(
// value: loadingProgress.expectedTotalBytes != null
// ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
//     : null,
// ),
// );
// }
// },
// errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
// return Image.asset("assets/images/failimageLoad.PNG"); // Display the fallback image in case of error
// },
//
// ),
// ),
// ),
// );
// }),
