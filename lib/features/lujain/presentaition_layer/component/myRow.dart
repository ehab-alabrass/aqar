import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/responsive_ui/ui_component/info_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyRow extends StatelessWidget {
  String text_1;
  String? text_2;

  MyRow({required this.text_1, this.text_2});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // scrollDirection: Axis.horizontal,
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.start,
        // crossAxisAlignment: CrossAxisAlignment.start,
        textDirection: TextDirection.rtl,
        children: [
          Text(text_1,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.myBlue,
                  fontSize: 22.sp)),
          Text(
            text_2!,
            style: TextStyle(color: AppColors.myBlue, fontSize: 21.sp),
            maxLines: null, // لا يوجد حد لعدد السطور
            softWrap: true,
            overflow: TextOverflow.visible,
          ),
        ],
      ),
    );
  }
}
