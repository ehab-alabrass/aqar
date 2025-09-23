import 'package:aqar/features/lujain/Bussnies_logic_layer/deleteEnableDisable/cubit.dart';
import 'package:aqar/features/lujain/Bussnies_logic_layer/deleteEnableDisable/states.dart';
import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/responsive_ui/ui_component/info_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'my_button.dart';
import 'my_text_form_field.dart';

class CustomDialog extends StatelessWidget {
  Text? title;
  String? greenButtonTitle;
  String? blueButtonTitle;
  VoidCallback? greenButtonFunction;
  VoidCallback? blueButtonFunction;

  CustomDialog({
    this.title,
    this.blueButtonFunction,
    this.greenButtonFunction,
    this.blueButtonTitle,
    this.greenButtonTitle,
  });

  @override
  Widget build(BuildContext context) {
    return InfoWidget(
      builder: (context, deviceinfo) {
        return BlocProvider(
          create: (BuildContext context) => DeleteEnableDisableCubit(),
          child:
              BlocConsumer<DeleteEnableDisableCubit, DeleteEnableDisableState>(
            listener: (state, context) {},
            builder: (context, state) {
              return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                elevation: 0.0,
                backgroundColor: Colors.transparent,
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Container(
                    padding: EdgeInsets.all(20.0),
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        title!,
                        SizedBox(height: 15.0),
                        state is LoadState
                            ? CircularProgressIndicator()
                            : SizedBox(
                                width: deviceinfo.localWidth,
                                height: deviceinfo.localHeight! / 11.h,
                                child: MyButton(
                                    text: greenButtonTitle,
                                    onPressed: greenButtonFunction,
                                    color: AppColors.myGreen),
                              ),
                        SizedBox(
                          width: deviceinfo.localWidth,
                          height: deviceinfo.localHeight! / 11.h,
                          child: MyButton(
                              text: blueButtonTitle,
                              onPressed: blueButtonFunction,
                              color: AppColors.myBlue),
                        ),
                      ],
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

void showCustomDialog(BuildContext context, Widget widget) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return widget;
    },
  );
}
