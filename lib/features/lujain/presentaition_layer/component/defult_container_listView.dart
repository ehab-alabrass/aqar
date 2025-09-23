
import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/responsive_ui/ui_component/info_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

//for services and notification

class DefultContainerListView extends StatelessWidget {
  final String? image;
  final VoidCallback? onPressed_onimage;
  final String ?text;
  final Widget? widget;


  DefultContainerListView({
     this.onPressed_onimage,
     this.text,
     this.image,
    this.widget,
  });

  @override
  Widget build(BuildContext context) {
    return  InfoWidget(
        builder:(context,deviceinfo){
          // print(deviceinfo.localHeight);
          // print(deviceinfo.localWidth);
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
              borderRadius:BorderRadius.circular(25),
              child: Card(
                color: AppColors.myGray,
                child: SingleChildScrollView(
                  // scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    textDirection:TextDirection.rtl ,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: ClipRRect(
                          borderRadius:BorderRadius.circular(10),
                          child: Image.asset(
                            image!,
                            fit: BoxFit.fill,
                            width:  deviceinfo.localWidth!/1.9.w,
                            height: deviceinfo.localHeight!/1.8.h,
                          ),
                        ),
                      ),
                      Column(
                        textDirection: TextDirection.rtl,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.only(top: 5.0),
                            child: Text(text!,
                              style: TextStyle(color: AppColors.myBlue,
                                  fontWeight: FontWeight.bold,fontSize: deviceinfo.localWidth!/10.sp),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 5.0),
                            child: SizedBox(
                                width: deviceinfo.localWidth ,
                                child: widget),
                          ),
                        ],
                      ),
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

