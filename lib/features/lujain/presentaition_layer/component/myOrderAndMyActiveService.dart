import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/responsive_ui/ui_component/info_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyOrderAndMyActiveServiceContainer extends StatelessWidget {
  String? text;
  String? date;
  Function()? ontap;

  MyOrderAndMyActiveServiceContainer({this.text, this.date, this.ontap});

  @override
  Widget build(BuildContext context) {
    return InfoWidget(builder: (context, deviceInfo) {
      return Padding(
        padding: const EdgeInsets.all(3),
        child: InkWell(
          onTap: ontap,
          child: Container(
            width: deviceInfo.localWidth,
            height: deviceInfo.localHeight! / 2,
            decoration: BoxDecoration(
                color: AppColors.myGray,
                borderRadius: BorderRadius.circular(15)),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(text!,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.myBlue,
                          fontSize: deviceInfo.localWidth! / 7.sp)),
                  Text(date!,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.myBlue,
                          fontSize: deviceInfo.localWidth! / 7.sp)),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
