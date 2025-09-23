import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../constants/colors.dart';
import '../../../constants/icons.dart';
import '../../../responsive_ui/ui_component/info_widget.dart';
import '../../component/my_scaffold.dart';
import '../../component/my_text_form_field.dart';
import '../../component/navigat-to.dart';
import 'add_practitioner2.dart';

class AddPractitionerOne extends StatelessWidget {
  const AddPractitionerOne({key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(
            alignment: Alignment.topRight,
            child: Text("إضافة مقدم خدمة")),
        leading: BackArrowIcon(context),
      ),
      body:body(context) ,
    );
  }
}


var service_controller=TextEditingController();
var name_controller=TextEditingController();
var phone_controller=TextEditingController();
var email_controller=TextEditingController();
var controller=TextEditingController();
var description_controller=TextEditingController();

Widget body(BuildContext context)=>
    InfoWidget(
      builder: (context,deviceinfo){
        return  SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: SizedBox(
              width: deviceinfo.screenWidth,
              height: deviceinfo.screenHeight,
              child: Column(
                children: [
                  MyTextFormField(
                    validator: (){},
                    controller: service_controller,
                    hintText: "الخدمة",
                    suffixIcon: Icon(Icons.add_shopping_cart,color: AppColors.myBlue,),
                    KeyboardType: TextInputType.text,

                  ),
                  MyTextFormField(
                    validator: (){},
                    controller: name_controller,
                    hintText: "الإسم",
                    suffixIcon: Icon(Icons.person,color: AppColors.myBlue,),
                    KeyboardType: TextInputType.text,

                  ),
                  MyTextFormField(
                    validator: (){},
                    controller: phone_controller,
                    hintText: "رقم الموبايل",
                    suffixIcon: Icon(Icons.phone,color: AppColors.myBlue,),
                    KeyboardType: TextInputType.text,

                  ),
                  MyTextFormField(
                    validator: (){},
                    controller: email_controller,
                    hintText: "الإيميل",
                    suffixIcon: Icon(Icons.email,color: AppColors.myBlue,),
                    KeyboardType: TextInputType.text,

                  ),
                  MyTextFormField(
                    validator: (){},
                    controller: controller,
                    hintText: "المحافظة",
                    suffixIcon: Icon(Icons.location_city,color: AppColors.myBlue,),
                    KeyboardType: TextInputType.phone,

                  ),
                  MyTextFormField(
                    validator: (){},
                    controller: description_controller,
                    hintText: "وصف",
                    suffixIcon: Icon(Icons.text_fields,color: AppColors.myBlue,),
                    KeyboardType: TextInputType.datetime,
                    ontap: (){
                      showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(1940),
                        lastDate:  DateTime.now(),
                      ).then((value) {
                        print(value);
                        // date_controller.text=DateFormat.yMMMd().toString();
                      });
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: TextButton(
                          onPressed: (){
                            navigateTo(context, AddPractitionerTow());
                          },
                          child: Text("Next",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: deviceinfo.screenWidth!/17,
                              color: AppColors.myBlue,
                            ),)),
                    ),
                  )
                ],
              ),
            ));
      },

    );