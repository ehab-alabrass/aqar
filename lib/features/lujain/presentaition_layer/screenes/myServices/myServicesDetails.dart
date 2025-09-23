import 'package:aqar/features/lujain/presentaition_layer/component/myRow.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../Bussnies_logic_layer/deleteEnableDisable/cubit.dart';
import '../../../Bussnies_logic_layer/deleteEnableDisable/states.dart';
import '../../../constants/colors.dart';
import '../../../constants/icons.dart';
import '../../../constants/letters.dart';
import '../../../data_layer/models/myServices/myServices_model.dart';
import '../../../responsive_ui/ui_component/info_widget.dart';
import '../../component/defult_container_listView.dart';
import '../../component/my_button.dart';
import '../../component/practitionerDetailesContainer.dart';
import '../../component/showDialog.dart';

class MyServiceDetails extends StatelessWidget {
  var model;

  // int ?myindex;
  int? curruntindex;

  MyServiceDetails(
      {key,
      // this.myindex,
      required this.model,
      this.curruntindex});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Align(alignment: Alignment.topRight, child: Text("تفاصيل خدمتي")),
        leading: BackArrowIcon(context),
      ),
      body: body(context, model, curruntindex),
    );
  }
}

Widget body(context, model, curruntindex) {
  return InfoWidget(builder: (context, deviceinfo) {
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
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.deleteEnableDisableModel.msg),
                  duration: Duration(seconds: 3),
                  backgroundColor: Colors.red,
                ),
              );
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
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.deleteEnableDisableModel.msg),
                    duration: Duration(seconds: 3),
                    backgroundColor: Colors.red,
                  ),
                );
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
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.deleteEnableDisableModel.msg),
                      duration: Duration(seconds: 3),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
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
                    width: deviceinfo.screenWidth,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Padding(
                            padding: const EdgeInsets.only(right: 8.0, left: 8),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: MyRow(
                                text_1: ':الاسم ',
                                text_2: model.name,
                              ),
                            )),
                        Padding(
                            padding: const EdgeInsets.only(right: 8.0, left: 8),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: MyRow(
                                text_1: ':المحافظة',
                                text_2: model.address[0].value.name,
                              ),
                            )),
                        Padding(
                            padding: const EdgeInsets.only(right: 8, left: 8),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: MyRow(
                                text_1: ':الايميل',
                                text_2: model.email,
                              ),
                            )),
                        Padding(
                            padding: const EdgeInsets.only(right: 8, left: 8),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: MyRow(
                                text_1: ':رقم الهاتف',
                                text_2:
                                    model.contactInformation[0].mobileNumber,
                              ),
                            )),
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
                                  title: deleteServiceMessage,
                                  blueButtonTitle: "اغلاق",
                                  greenButtonTitle: "حذف",
                                  greenButtonFunction: () {
                                    print(model.id);
                                    cubit.deleteMyService(model.id);
                                    Navigator.of(context).pop();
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
                          if (curruntindex == 0) {
                            showDialog<bool>(
                                context: context,
                                builder: (context) {
                                  return CustomDialog(
                                    title: turnoffServiceMessage,
                                    blueButtonTitle: "اغلاق",
                                    greenButtonTitle: "تعطيل",
                                    greenButtonFunction: () {
                                      cubit.disableMyService(model.id);
                                      Navigator.of(context).pop();
                                      // print("jjjjjjjjjjjjjjj${cubit.deleteEnableDisableModel!.msg}");
                                    },
                                    blueButtonFunction: () {
                                      Navigator.of(context).pop();
                                    },
                                  );
                                });
                          } else {
                            if (curruntindex == 1) {
                              showDialog<bool>(
                                  context: context,
                                  builder: (context) {
                                    return CustomDialog(
                                      title: turnOnServiceMessage,
                                      blueButtonTitle: "اغلاق",
                                      greenButtonTitle: "تفعيل",
                                      greenButtonFunction: () {
                                        cubit.enableMyService(model.id);
                                        Navigator.of(context).pop();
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
                                      title: Text("لا يمكنك تعطيل طلب "),
                                      blueButtonTitle: "اغلاق",
                                      // greenButtonTitle: "تفعيل",
                                      // greenButtonFunction: () {
                                      //   cubit.enableMyService(model.id);
                                      //   Navigator.of(context).pop();
                                      // },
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
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16, left: 16),
                    child: Text(
                      "معرض الأعمال",
                      style: TextStyle(
                        color: AppColors.myBlue,
                        fontSize: deviceinfo.screenWidth! / 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Conditional.single(
                  context: context,
                  conditionBuilder: (BuildContext context) =>
                      model.business.isNotEmpty,
                  widgetBuilder: (BuildContext context) {
                    // print(practitioneModel.serviceProviders[myindex].business_gallery[0].url);
                    return SizedBox(
                      width: deviceinfo.screenWidth,
                      height: deviceinfo.screenHeight! / 2.2,
                      child: GridView.count(
                        crossAxisCount: 2,
                        children: List.generate(
                          model.business.length,
                          (index) => Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Image.network(
                              model.business[index].url,
                              fit: BoxFit.fill,
                              loadingBuilder: (BuildContext context,
                                  Widget child,
                                  ImageChunkEvent? loadingProgress) {
                                if (loadingProgress == null) {
                                  return child; // The image is fully loaded, display it
                                } else {
                                  return Center(
                                    child: CircularProgressIndicator(
                                      value:
                                          loadingProgress.expectedTotalBytes !=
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
                              errorBuilder: (BuildContext context, Object error,
                                  StackTrace? stackTrace) {
                                return Image.asset(
                                    "assets/images/failimageLoad.PNG"); // Display the fallback image in case of error
                              },
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  fallbackBuilder: (BuildContext context) {
                    return SizedBox(
                      width: deviceinfo.screenWidth,
                      height: deviceinfo.screenHeight! / 2.2,
                      child: Center(
                        child: Text(
                          "لايوجد معرض أعمال ",
                          style: TextStyle(
                            color: AppColors.myGray,
                            fontSize: deviceinfo.screenWidth! / 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  });
}
