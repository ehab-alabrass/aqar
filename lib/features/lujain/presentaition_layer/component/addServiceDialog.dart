import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/responsive_ui/ui_component/info_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../Bussnies_logic_layer/deleteEnableDisable/cubit.dart';
import '../../Bussnies_logic_layer/deleteEnableDisable/states.dart';
import '../../Bussnies_logic_layer/services/cubit.dart';
import '../../Bussnies_logic_layer/services/states.dart';
import 'my_button.dart';
import 'my_text_form_field.dart';

class AddServiceDialog extends StatelessWidget {
  var serviceNameRequest = TextEditingController();
  var serviceDescriptionRequest = TextEditingController();
  bool isEditing = false;

  final formState = GlobalKey<FormState>();

  String? name;
  String? description;
  int? id;

  AddServiceDialog(
    this.id,
    this.name,
    this.description,
  );

  @override
  Widget build(BuildContext context) {
    if (id != 0) {
      isEditing = true;
    }

    if (name != null) {
      serviceNameRequest.text = name!;
    }
    if (description != null) {
      serviceDescriptionRequest.text = description!;
    }

    return InfoWidget(
      builder: (context, deviceinfo) {
        return SizedBox(
          height: deviceinfo.screenHeight! / 2.h,
          width: deviceinfo.screenWidth! / 2.w,
          child: Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            elevation: 0.0,
            backgroundColor: Colors.transparent,
            child: SizedBox(
                height: deviceinfo.screenHeight! / 1.6.h,
                width: deviceinfo.screenWidth! / 2.w,
                child: contentBox(context)),
          ),
        );
      },
    );
  }

  Widget contentBox(BuildContext context) {
    return InfoWidget(
      builder: (context, deviceinfo) {
        return BlocProvider(
          create: (BuildContext context) => ServiceCubit(),
          child: BlocConsumer<ServiceCubit, ServiceState>(
            listener: (context, state) {
              if (state is SuccessAddServicesCategoryState) {
                if (state.addServiceCategoryModel.status == true) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.addServiceCategoryModel.msg),
                      duration: Duration(seconds: 3),
                      backgroundColor: Colors.green,
                    ),
                  );
                  serviceNameRequest.clear();
                  serviceDescriptionRequest.clear();
                  Navigator.of(context).pop();
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.addServiceCategoryModel.msg),
                      duration: Duration(seconds: 3),
                      backgroundColor: Colors.red,
                    ),
                  );
                  serviceNameRequest.clear();
                  serviceDescriptionRequest.clear();
                  Navigator.of(context).pop();
                }
              } else {
                if (state is SuccessEditeServicesCategoryState) {
                  if (state.deleteEnableDisableModel.status == true) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.deleteEnableDisableModel.msg),
                        duration: Duration(seconds: 3),
                        backgroundColor: Colors.green,
                      ),
                    );
                    serviceNameRequest.clear();
                    serviceDescriptionRequest.clear();
                    Navigator.of(context).pop();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.deleteEnableDisableModel.msg),
                        duration: Duration(seconds: 3),
                        backgroundColor: Colors.red,
                      ),
                    );
                    serviceNameRequest.clear();
                    serviceDescriptionRequest.clear();
                    Navigator.of(context).pop();
                  }
                }
              }
            },
            builder: (context, state) {
              var cubit = ServiceCubit.get(context);
              return SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Form(
                  key: formState,
                  child: Container(
                    height: deviceinfo.screenHeight! / 1.4.h,
                    width: deviceinfo.screenWidth! / 2.w,
                    padding: EdgeInsets.all(20.0),
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: SizedBox(
                      // height: deviceinfo.screenHeight!/2,
                      // width: deviceinfo.screenWidth!/2,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          const Text(
                            'إضافة صنف خدمات جديدة',
                            style: TextStyle(
                              fontSize: 22.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 15.0.h),
                          MyTextFormField(
                            validator: (value) {
                              if (value.isEmpty) {
                                return "املئ الحقل من فضلك ";
                              }
                              return null;
                            },
                            hintText: "اسم الخدمة ",
                            KeyboardType: TextInputType.text,
                            controller: serviceNameRequest,
                          ),
                          MyTextFormField(
                            validator: (value) {
                              if (value.isEmpty) {
                                return "املئ الحقل من فضلك ";
                              }
                              return null;
                            },
                            hintText: "وصف الخدمة",
                            KeyboardType: TextInputType.text,
                            controller: serviceDescriptionRequest,
                          ),
                          SizedBox(height: 22.0.h),
                          state is LoadAddServicesCategoryState ||
                                  state is LoadState
                              ? CircularProgressIndicator()
                              : SizedBox(
                                  width: deviceinfo.localWidth,
                                  height: deviceinfo.localHeight! / 6.5.h,
                                  child: MyButton(
                                      text: "إرسال طلب الإضافة",
                                      onPressed: () {
                                        if (formState.currentState!
                                            .validate()) {
                                          print(serviceNameRequest.text);
                                          print(serviceDescriptionRequest.text);
                                          if (isEditing == false) {
                                            cubit.addServiceCategory(
                                              name: serviceNameRequest.text,
                                              description:
                                                  serviceDescriptionRequest
                                                      .text,
                                            );
                                          } else {
                                            cubit
                                                .editeAddServiceCategoriesOrder(
                                              id: id!,
                                              name: serviceNameRequest.text,
                                              desicription:
                                                  serviceDescriptionRequest
                                                      .text,
                                            );
                                          }
                                        }
                                      },
                                      color: AppColors.myGreen),
                                ),
                          SizedBox(
                            width: deviceinfo.localWidth,
                            height: deviceinfo.localHeight! / 6.5,
                            child: MyButton(
                                text: "إغلاق",
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                color: AppColors.myBlue),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

void addServiceDialog(
    BuildContext context, int? id, String? name, String? description) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AddServiceDialog(id!, name!, description!);
    },
  );
}
