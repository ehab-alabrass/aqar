import 'dart:developer';

import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:aqar/core/params/request_param.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:aqar/features/properties/presentation/manager/cubites/requests/request_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;

class PropirtyDetails extends StatelessWidget {
  final Datum data;

  ImageProvider image = const AssetImage("assets/images/bgc.png");

  PropirtyDetails({required this.data});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: AppBar(
          title: Text('تفاصيل العقار'),
          backgroundColor: Colors.transparent,
        ),
        body: SingleChildScrollView(
          child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width / 10),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        border: Border.all(color: Colors.black),
                        color: AppColors.myGray2,
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: height / 5,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              border: Border.all(color: Colors.black),
                              image: DecorationImage(
                                  image: new NetworkImage(
                                      data.propertyImages[0].url),
                                  fit: BoxFit.cover),
                            ),
                          ),
                          Padding(
                              padding:
                                  EdgeInsets.symmetric(horizontal: width / 50),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Column(
                                        children: [
                                          Text("صاحب العقار"),
                                          Text("تاريخ النشر"),
                                        ],
                                      ),
                                      CircleAvatar(
                                        radius: 30,
                                        backgroundImage: image,
                                      ),
                                    ],
                                  ),
                                  Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: width / 20),
                                      child:
                                          const Divider(color: Colors.black)),
                                  Padding(
                                      padding: EdgeInsets.all(width / 50),
                                      child: Column(
                                        children: [
                                          Text(
                                              'المحافظة:${data.address[0].value.name}'),
                                          Text(
                                              'المنطقة:${data.address[1].value.name}'),
                                          Text(
                                              'المدينة:${data.address[2].value.name}'),
                                          Text('السعر:${data.price}'),
                                          Text('المساحة:${data.area}'),
                                          Text(
                                              'نوع الملكية:${data.typeOwner.type}'),
                                          Text(
                                              'نوع العقار:${data.categoryRealEstateType.type}'),
                                          Text(
                                              'الإكساء:${data.claddingLevel.name}'),
                                          Text('عدد الغرف'),
                                          Text('المميزات'),
                                        ],
                                      )),
                                ],
                              )),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: height / 25,
                    ),
                    // BlocProvider(
                    //   create: (context) => di.obj<RequestCubit>()
                    //     ..param = RequestParam(data.id, data.typePublication.id,
                    //         data.serialNumber, "description"),
                    //   child: BlocConsumer<RequestCubit, RequestState>(
                    //     listener: (context, state) {
                    //       if (state is RequestSuccess) {
                    //         ScaffoldMessenger.of(context).showSnackBar(
                    //             SnackBar(content: Text("success")));
                    //       }
                    //       if (state is RequestFailed) {
                    //         ScaffoldMessenger.of(context).showSnackBar(
                    //             SnackBar(content: Text(state.message)));
                    //       }
                    //     },
                    //     builder: (context, state) {
                    //       return TextButton(
                    //         child: (state is RequestLoading)
                    //             ? CircularProgressIndicator()
                    //             : Text(
                    //                 data.typePublication.id == 2
                    //                     ? "إرسال طلب شراء "
                    //                     : "",
                    //                 style: TextStyle(color: Colors.white),
                    //               ),
                    //         onPressed: () {
                    //           context.read<RequestCubit>().sendRequest();
                    //         },
                    //         style: TextButton.styleFrom(
                    //             backgroundColor: AppColors.myBlue),
                    //       );
                    //     },
                    //   ),
                    // ),
                    SizedBox(
                      height: height / 25,
                    ),
                    TextButton(
                      child: Text(
                        "إتصال",
                        style: TextStyle(color: Colors.white),
                      ),
                      onPressed: () async {
                        launchUrlString('tel:+963951450136');
                      },
                      style: TextButton.styleFrom(
                          backgroundColor: AppColors.myGreen),
                    )
                  ])),
        ));
  }
}
