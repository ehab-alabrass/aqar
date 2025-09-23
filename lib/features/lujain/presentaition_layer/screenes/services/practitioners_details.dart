import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../Bussnies_logic_layer/services/cubit.dart';
import '../../../Bussnies_logic_layer/services/states.dart';
import '../../../constants/colors.dart';
import '../../../constants/icons.dart';
import '../../../constants/letters.dart';
import '../../../data_layer/models/service/practitione_model.dart';
import '../../../responsive_ui/ui_component/info_widget.dart';
import '../../component/defult_container_listView.dart';
import '../../component/myRow.dart';
import '../../component/my_button.dart';
import '../../component/my_scaffold.dart';
import '../../component/practitionerDetailesContainer.dart';
import '../../component/showDialog.dart';

class PractitionersDetails extends StatelessWidget {
  PractitioneModel? practitioneModel;
  int? myindex;

  PractitionersDetails(this.practitioneModel, this.myindex, {key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Align(
            alignment: Alignment.topRight, child: Text("تفاصيل مقدم الخدمة")),
        leading: BackArrowIcon(context),
      ),
      body: body(context, practitioneModel, myindex),
    );
  }
}

Widget body(BuildContext context, practitioneModel, myindex) {
  return BlocProvider(
    create: (BuildContext context) => ServiceCubit(),
    child: BlocConsumer<ServiceCubit, ServiceState>(
      listener: (context, state) {},
      builder: (context, state) {
        // var cubit=ServiceCubit.get(context);
        // var practitionerdetails=cubit.getPractitionerDetails();
        return InfoWidget(builder: (context, deviceinfo) {
          print(deviceinfo.screenWidth);
          print(deviceinfo.screenHeight);
          return SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                SizedBox(
                  // width:deviceinfo.screenWidth!.w ,
                  // height: deviceinfo.screenHeight!/3.h,
                  child: Expanded(
                    child: PractitionerDetailesContainer(
                      widget: SizedBox(
                        width: deviceinfo.screenWidth,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                                padding:
                                    const EdgeInsets.only(right: 8.0, left: 8),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: MyRow(
                                    text_1: ':الاسم ',
                                    text_2: practitioneModel
                                        .serviceProviders[myindex].name,
                                  ),
                                )),
                            Padding(
                                padding:
                                    const EdgeInsets.only(right: 8.0, left: 8),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: MyRow(
                                    text_1: ':المحافظة',
                                    text_2: practitioneModel
                                        .serviceProviders[myindex]
                                        .address[0]
                                        .value
                                        .name,
                                  ),
                                )),
                            Padding(
                                padding:
                                    const EdgeInsets.only(right: 8, left: 8),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: MyRow(
                                    text_1: ':الايميل',
                                    text_2: practitioneModel
                                        .serviceProviders[myindex].email,
                                  ),
                                )),
                            Padding(
                                padding:
                                    const EdgeInsets.only(right: 8, left: 8),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: MyRow(
                                    text_1: ':رقم الهاتف',
                                    text_2: practitioneModel
                                        .serviceProviders[myindex]
                                        .contactInformation[0]
                                        .mobileNumber,
                                  ),
                                )),
                            Align(
                                alignment: Alignment.center,
                                child: SizedBox(
                                  width: deviceinfo.localWidth! / 3.5,
                                  height: deviceinfo.screenHeight! / 13,
                                  child: MyButton(
                                    color: AppColors.myGreen,
                                    onPressed: () {
                                      //طبعا هون في تابع انو بيختبر اذا هو عامل تسجيل دخول أو لاء قبل عرض الديالوغ
                                      showDialog<bool>(
                                          context: context,
                                          builder: (context) {
                                            return CustomDialog(
                                              title: createAccountMessage,
                                              blueButtonFunction: () {},
                                              blueButtonTitle: "إنشاء حساب",
                                              greenButtonTitle: "تسجيل الدخول",
                                              greenButtonFunction: () {},
                                            );
                                          });
                                    },
                                    text: "اتصال",
                                  ),
                                )),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16, left: 16),
                    child: Text(
                      "معرض الأعمال",
                      style: TextStyle(
                        color: AppColors.myBlue,
                        fontSize: deviceinfo.screenWidth! / 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Conditional.single(
                  context: context,
                  conditionBuilder: (BuildContext context) =>
                      practitioneModel.serviceProviders[myindex].business !=
                      null,
                  widgetBuilder: (BuildContext context) {
                    // print(practitioneModel.serviceProviders[myindex].business_gallery[0].url);
                    return SizedBox(
                      width: deviceinfo.screenWidth,
                      height: deviceinfo.screenHeight! / 2.2,
                      child: GridView.count(
                        crossAxisCount: 2,
                        children: List.generate(
                          practitioneModel
                              .serviceProviders[myindex].business.length,
                          (index) => Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Image.network(
                                practitioneModel.serviceProviders[myindex]
                                    .business[index].url,
                                fit: BoxFit.fill),
                          ),
                        ),
                      ),
                    );
                  },
                  fallbackBuilder: (BuildContext context) {
                    return SizedBox(
                      width: deviceinfo.screenWidth,
                      height: deviceinfo.screenHeight! / 2.2,
                      child: Center(
                        child: Text(
                          "لايوجد معرض أعمال ",
                          style: TextStyle(
                            color: AppColors.myGray,
                            fontSize: deviceinfo.screenWidth! / 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        });
      },
    ),
  );
}
