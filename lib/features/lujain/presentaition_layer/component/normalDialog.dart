import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constants/colors.dart';

class NormalDialog extends StatelessWidget {
  String title;
  List<Widget> texts;
   NormalDialog({super.key,required this.title,required this.texts});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Directionality(
        textDirection: TextDirection.rtl,
        child: Text(title,
          style: TextStyle(
            fontSize: 17.0.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.myGreen,
          ),
        ),
      ),
      actions: texts,

    );;
  }
}
