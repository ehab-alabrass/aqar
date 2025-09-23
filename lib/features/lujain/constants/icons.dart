import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../presentaition_layer/component/my_button.dart';
import '../presentaition_layer/component/my_text_form_field.dart';

// app icons
Widget BackArrowIcon(BuildContext context) => InkWell(
      onTap: () {
        Navigator.pop(context);
      },
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Image.asset(
          "assets/images/back-arrow.png",
          fit: BoxFit.fill,
        ),
      ),
    );

//search icon
Widget SearchIcon(BuildContext context) => SizedBox(
      // height: MediaQuery.of(context).size.height/18,
      // width: MediaQuery.of(context).size.width/10,
      height: 30.r,
      width: 30.r,
      child: Image.asset(
        "assets/images/search.png",
        height: MediaQuery.of(context).size.height / 5.3,
        fit: BoxFit.fill,
      ),
    );

// these icons for nav bar
Widget ServiceNavBarIcon(BuildContext context) => SizedBox(
    // height: MediaQuery.of(context).size.height/20,
    // width: MediaQuery.of(context).size.width/15,
    height: 30.r,
    width: 30.r,
    child: Image.asset(
      color: Colors.white,
      "assets/images/service.png",
      height: MediaQuery.of(context).size.height / 5.3,
      fit: BoxFit.fill,
    ));

Widget HomeNavBarIcon(BuildContext context) => SizedBox(
    // height: MediaQuery.of(context).size.height/20,
    // width: MediaQuery.of(context).size.width/15,4
    height: 30.r,
    width: 30.r,
    child: Image.asset(
      color: Colors.white,
      "assets/images/home.png",
      height: MediaQuery.of(context).size.height / 5.3,
      fit: BoxFit.fill,
    ));

Widget NotificationNavBarIcon(BuildContext context) => SizedBox(
    // height: MediaQuery.of(context).size.height/20,
    // width: MediaQuery.of(context).size.width/15,
    height: 30.r,
    width: 30.r,
    child: Image.asset(
      "assets/images/notification.png",
      height: MediaQuery.of(context).size.height / 5.3,
      fit: BoxFit.fill,
    ));

Widget ProjectsNavBarIcon(BuildContext context) => SizedBox(
    // height: MediaQuery.of(context).size.height/20,
    // width: MediaQuery.of(context).size.width/15,
    height: 30.r,
    width: 30.r,
    child: Image.asset(
      color: Colors.white,
      "assets/images/projects.png",
      height: MediaQuery.of(context).size.height / 5.3,
      fit: BoxFit.fill,
    ));

Widget BuyRequestsNavBarIcon(BuildContext context) => SizedBox(
    // height: MediaQuery.of(context).size.height/20,
    // width: MediaQuery.of(context).size.width/15,
    height: 30.r,
    width: 30.r,
    child: Image.asset(
      color: Colors.white,
      "assets/images/buy-request.png",
      height: MediaQuery.of(context).size.height / 5.3,
      fit: BoxFit.fill,
    ));

Widget ProfileNavBarIcon(BuildContext context) => SizedBox(
    height: 30.r,
    width: 30.r,
    // height: MediaQuery.of(context).size.height/20,
    // width: MediaQuery.of(context).size.width/15,
    child: Image.asset(
      color: Colors.white,
      "assets/images/profile.png",
      height: MediaQuery.of(context).size.height / 5.3,
      fit: BoxFit.fill,
    ));

// these icons for services part

Widget AddServiceIcon(BuildContext context) => InkWell(
      onTap: () {
        // هاد التابع بالكيوبت ترا ها
        //تابع إظهار الرساله تبع انشاء الحساب تابع واحد بالكيوبت اذا ماعندو حساب بتطلع واذا عندو بكمل بالإضافة
        showDialog<bool>(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text(
                  "إضافة صنف خدمات جديد",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    color: AppColors.myBlue,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                shadowColor: AppColors.myGreen,
                scrollable: true,
                actions: [
                  MyTextFormField(
                    validator: () {},
                    hintText: "اسم الخدمة",
                    KeyboardType: TextInputType.text,
                    controller: TextEditingController(),
                  ),
                  MyTextFormField(
                    validator: () {},
                    hintText: "وصف الخدمة",
                    KeyboardType: TextInputType.text,
                    controller: TextEditingController(),
                  ),
                  MyButton(
                      text: "غرسال طلب الإضافة",
                      onPressed: () {},
                      color: AppColors.myGreen),
                  MyButton(
                      text: "إغلاق", onPressed: () {}, color: AppColors.myBlue),
                ],
              );
            });
      },
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              height: MediaQuery.of(context).size.height / 18,
              width: MediaQuery.of(context).size.width / 10,
              child: Image.asset(
                "assets/images/house-services.png",
                height: MediaQuery.of(context).size.height / 5.3,
                fit: BoxFit.fill,
              ),
            ),
          ),
          Align(
              alignment: Alignment.centerRight,
              child: Icon(
                Icons.add_circle_outline,
                color: AppColors.myBlue,
                size: 25,
              )),
        ],
      ),
    );

//send icon
Widget SendIcon(BuildContext context) => SizedBox(
    height: 25.r,
    width: 30.r,
    // height: MediaQuery.of(context).size.height/20,
    // width: MediaQuery.of(context).size.width/15,
    child: Image.asset(
      "assets/images/message.png",
      height: MediaQuery.of(context).size.height / 4.h,
      fit: BoxFit.fill,
    ));

//notification icon
Widget NotificationIcon(BuildContext context) => SizedBox(
    height: 25.h,
    width: 30.w,
    // height: MediaQuery.of(context).size.height/20,
    // width: MediaQuery.of(context).size.width/15,
    child: Image.asset(
      "assets/images/tick.png",
      height: MediaQuery.of(context).size.height / 4.h,
      fit: BoxFit.fill,
    ));
