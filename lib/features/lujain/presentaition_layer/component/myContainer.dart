import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/responsive_ui/ui_component/info_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyContainer extends StatelessWidget {
  Icon ?icon;
  // String text;
  Function() ?ontap;
  double? width;
  double ?height;
  Widget ?widget;
  MyContainer({this.icon, this.ontap,this.width,this.height, this.widget});

  @override
  Widget build(BuildContext context) {
    return InfoWidget(
      builder: (context,deviceInfo) {
        return  Padding(
          padding: const EdgeInsets.only(top:8,right: 15,left: 15),
          child: InkWell(
            onTap: ontap,
            child: Container(
              width: width!=null?width:deviceInfo.screenWidth!.w,
              height: height!=null?height:deviceInfo.screenHeight!/9.h,
              decoration: BoxDecoration(
                color: AppColors.myGray,
                 borderRadius: BorderRadius.circular(15)

              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  textDirection: TextDirection.rtl,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: icon,
                    ),
                    widget!,
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }
}
