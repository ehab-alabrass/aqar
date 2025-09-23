import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/responsive_ui/ui_component/info_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

//for services and notification

class PractitionerDetailesContainer extends StatelessWidget {
  final Widget? widget;

  PractitionerDetailesContainer({
    this.widget,
  });

  @override
  Widget build(BuildContext context) {
    return InfoWidget(builder: (context, deviceinfo) {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: Card(
            color: AppColors.myGray,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 5.0),
              child: widget,
            ),
          ),
        ),
      );
    });
  }
}

//مشان اذا كلمة متاح ضرورية
// Column(
// textDirection: TextDirection.rtl,
// mainAxisAlignment: MainAxisAlignment.start,
// crossAxisAlignment: CrossAxisAlignment.start,
// children: <Widget>[
// // Padding(
// //   padding: const EdgeInsets.only(top: 5.0,right:8.0,left: 8),
// //   child: Text("الحالة: متاح",
// //     style: TextStyle(color: AppColors.myBlue,
// //         fontWeight: FontWeight.bold,fontSize: deviceinfo.localWidth!/10.sp),
// //   ),
// // ),
// Padding(
// padding: const EdgeInsets.only(bottom: 5.0),
// child: widget,
// ),
// ],
// ),
