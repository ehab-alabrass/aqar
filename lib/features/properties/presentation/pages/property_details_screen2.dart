import 'package:aqar/core/params/request_param.dart';
import 'package:aqar/features/lujain/constants/icons.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/myOrderAndMyActiveService.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/myRow.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/practitionerDetailesContainer.dart';
import 'package:aqar/features/lujain/responsive_ui/ui_component/info_widget.dart';
import 'package:aqar/features/profile/presentation/pages/login_screen.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:aqar/features/properties/presentation/manager/cubites/requests/request_cubit.dart';
import 'package:aqar/features/requests&orders/presentation/widgets/send_request_alert.dart';
import 'package:date_format/date_format.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/flutter_conditional_rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;

import '../../../../core/config/themes/app_colors.dart';

class PropertyDetailsScreen2 extends StatelessWidget {
  final Datum item;

  const PropertyDetailsScreen2({super.key, required this.item});

  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title:
            Align(alignment: Alignment.topRight, child: Text("تفاصيل العقار")),
        leading: BackArrowIcon(context),
      ),
      body: body(item, width, height),
    );
  }
}

Widget body(Datum item, double width, double height) {
  return InfoWidget(builder: (context, deviceInfo) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        children: [
          SizedBox(
            width: deviceInfo.screenWidth,
            height: deviceInfo.screenHeight! / 4.h,
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: item.propertyImages.length,
                  itemBuilder: (BuildContext context, int index) {
                    print(item.propertyImages[index].url);
                    return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: InkWell(
                          onTap: () async {},
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20)),
                            width: deviceInfo.localWidth! / 2,
                            height: deviceInfo.localHeight,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.network(
                                item.propertyImages[index].url,
                                fit: BoxFit.fill,
                                loadingBuilder: (BuildContext context,
                                    Widget child,
                                    ImageChunkEvent? loadingProgress) {
                                  if (loadingProgress == null) {
                                    return child; // The image is fully loaded, display it
                                  } else {
                                    return Center(
                                      child: CircularProgressIndicator(
                                        value: loadingProgress
                                                    .expectedTotalBytes !=
                                                null
                                            ? loadingProgress
                                                    .cumulativeBytesLoaded /
                                                loadingProgress
                                                    .expectedTotalBytes!
                                            : null,
                                      ),
                                    );
                                  }
                                },
                                errorBuilder: (BuildContext context,
                                    Object error, StackTrace? stackTrace) {
                                  return Image.asset(
                                      "assets/images/failimageLoad.PNG"); // Display the fallback image in case of error
                                },
                              ),
                            ),
                          ),
                        ));
                  }),
            ),
          ),
          PractitionerDetailesContainer(
            widget: SizedBox(
              width: deviceInfo.screenWidth,
              child: SingleChildScrollView(
                  child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                      padding: const EdgeInsets.only(right: 8.0, left: 8),
                      child: MyRow(
                        text_1: 'رقم العقار: ',
                        text_2: item.serialNumber.toString(),
                      )),
                  Padding(
                      padding: const EdgeInsets.only(right: 8.0, left: 8),
                      child: MyRow(
                        text_1: 'نوع الملكية:',
                        text_2: item.typeOwner.type,
                      )),
                  Padding(
                      padding: const EdgeInsets.only(right: 8, left: 8),
                      child: MyRow(
                        text_1: 'مستوى الاكساء:',
                        text_2: item.claddingLevel.name,
                      )),
                  Padding(
                      padding: const EdgeInsets.only(right: 8, left: 8),
                      child: MyRow(
                        text_1: 'السعر: ',
                        text_2: item.price.toString(),
                      )),
                  Padding(
                      padding: const EdgeInsets.only(right: 8, left: 8),
                      child: MyRow(
                        text_1: 'نوع العقار: ',
                        text_2: item.categoryRealEstateType.type,
                      )),
                  Conditional.single(
                    context: context,
                    conditionBuilder: (context) => item.room.length != 0,
                    widgetBuilder: (context) => SizedBox(
                      height: deviceInfo.localHeight! / 4.h,
                      child: SingleChildScrollView(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                              padding: const EdgeInsets.only(right: 8, left: 8),
                              child: MyRow(
                                text_1: 'عدد الغرف: ',
                                text_2: item.room.length.toString(),
                              )),
                          SizedBox(
                            height: deviceInfo.localHeight! / 6.h,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: item.room.length,
                              itemBuilder: (BuildContext context, int index) =>
                                  MyOrderAndMyActiveServiceContainer(
                                text: item.room[index].type,
                                date: "",
                              ),
                            ),
                          ),
                        ],
                      )),
                    ),
                  ),
                  Conditional.single(
                    context: context,
                    conditionBuilder: (context) => item.direction.length != 0,
                    widgetBuilder: (context) => SizedBox(
                      height: deviceInfo.localHeight! / 4.h,
                      child: SingleChildScrollView(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                              padding: const EdgeInsets.only(right: 8, left: 8),
                              child: MyRow(
                                text_1: 'الاتجاهات: ',
                                text_2: item.direction.length.toString(),
                              )),
                          Directionality(
                            textDirection: TextDirection.ltr,
                            child: SizedBox(
                              height: deviceInfo.localHeight! / 6.h,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: item.direction.length,
                                itemBuilder:
                                    (BuildContext context, int index) =>
                                        MyOrderAndMyActiveServiceContainer(
                                  text: item.direction[index].type,
                                  date: "",
                                ),
                              ),
                            ),
                          ),
                        ],
                      )),
                    ),
                  ),
                  Conditional.single(
                    context: context,
                    conditionBuilder: (context) =>
                        item.serviceAndVirtues.length != 0,
                    widgetBuilder: (context) => SizedBox(
                      height: deviceInfo.localHeight! / 4.h,
                      child: SingleChildScrollView(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                              padding: const EdgeInsets.only(right: 8, left: 8),
                              child: MyRow(
                                text_1: 'الميزات: ',
                                text_2:
                                    item.serviceAndVirtues.length.toString(),
                              )),
                          Directionality(
                            textDirection: TextDirection.rtl,
                            child: SizedBox(
                              height: deviceInfo.localHeight! / 6.h,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: item.serviceAndVirtues.length,
                                itemBuilder:
                                    (BuildContext context, int index) =>
                                        MyOrderAndMyActiveServiceContainer(
                                  text: item.serviceAndVirtues[index].type,
                                  date: "",
                                ),
                              ),
                            ),
                          ),
                        ],
                      )),
                    ),
                  ),
                ],
              )),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              TextButton(
                style: TextButton.styleFrom(backgroundColor: AppColors.myBlue),
                onPressed: () async {
                  if (di.obj<SharedPreferences>().getString("token") == null) {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => LoginScreen(null)));
                  } else {
                    showDialog(
                        context: context,
                        builder: (context) {
                          return StatefulBuilder(
                              builder: (context, setState) => AlertDialog(
                                      content: SendRequestAlert(
                                    width: width / 5,
                                    height: height / 1.8,
                                    param: RequestParam(
                                        item.id,
                                        item.typePublication.id,
                                        item.serialNumber,
                                        " لايوجد ملاحظات",
                                        null),
                                  )));
                        });
                  }
                },
                child:
                    Text("إرسال طلب", style: TextStyle(color: AppColors.white)),
              ),
              TextButton(
                style: TextButton.styleFrom(backgroundColor: AppColors.myGreen),
                onPressed: () async {
                  launchUrlString('tel:+963951450136');
                },
                child: Text(
                  "إتصل بالشركة",
                  style: TextStyle(color: AppColors.white),
                ),
              )
            ],
          ),
        ],
      ),
    );
  });
}
