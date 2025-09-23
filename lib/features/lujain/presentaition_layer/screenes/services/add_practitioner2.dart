
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Bussnies_logic_layer/services/cubit.dart';
import '../../../Bussnies_logic_layer/services/states.dart';
import '../../../constants/colors.dart';
import '../../../constants/icons.dart';
import '../../../responsive_ui/ui_component/info_widget.dart';
import '../../component/my_button.dart';
import '../../component/my_scaffold.dart';

class AddPractitionerTow extends StatelessWidget {
  const AddPractitionerTow({key});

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

Widget body(BuildContext context) => BlocProvider(
  create: (BuildContext context) => ServiceCubit(),
  child: BlocBuilder<ServiceCubit, ServiceState>(
    builder: (context, state) {
      return InfoWidget(
        builder: (context, deviceinfo) {
          return SizedBox(
            width: deviceinfo.screenWidth,
            height: deviceinfo.screenHeight,
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "صور الشهادة",
                      style: TextStyle(
                          color: AppColors.myBlue,
                          fontSize: deviceinfo.screenWidth!/ 15,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(
                    width: deviceinfo.screenWidth,
                    height: deviceinfo.screenHeight!/1.5,
                    child: GridView.builder(
                      padding: const EdgeInsets.all(10.0),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10.0,
                        crossAxisSpacing: 10.0,
                        childAspectRatio: 1,
                      ),
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            color: AppColors.myGray,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.add,
                              color: AppColors.myBlue,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: SizedBox(
                      width: deviceinfo.screenWidth!/ 2.5,
                      height: deviceinfo.screenHeight!/ 11,
                      child: MyButton(
                        text: "ارسال طلب",
                        onPressed: () {
                          ServiceCubit.get(context).addPractitioner(
                            // name: ,
                            // token: ,
                            // email: ,
                            // business: ,
                            // category_service_id: ,
                            // descreption: ,
                            // governorate_id:  ,
                            // identyfie: ,
                            // mobile_number: ,
                          );
                        },
                        color: AppColors.myBlue,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  ),
);
