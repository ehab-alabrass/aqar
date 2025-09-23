import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';




class MyScaffolad extends StatelessWidget {
  String ?appBar_title;
  List<Widget>? actions;
  Widget ?leading;
  Widget  ?drawer;
  Widget? body;
  Key ?key;
  Widget ?floatingActionButton;
  BuildContext ?context;

   MyScaffolad({
      this.appBar_title,
     this.actions,
     this.leading,
     this.drawer,
     this.key,
      this.body,
     this.floatingActionButton,
     this.context,
   });

  @override
  Widget build(context) {
    return Scaffold(
      key: key,
      backgroundColor: Colors.white60,
      appBar: AppBar(
        backgroundColor: Colors.white60,
        title: Align(
          alignment: Alignment.topRight,
          child: Text(appBar_title!,
          // textDirection: TextDirection.rtl,
            style: TextStyle(
              color: AppColors.myBlue,
              fontSize:29.sp,
              fontWeight: FontWeight.bold,),
          ),
        ),
        elevation: 0.0,
        actions:actions,
        leading:leading,
      ),
      drawer: drawer,
      floatingActionButton:floatingActionButton,
      body: body,
    );
  }
}
