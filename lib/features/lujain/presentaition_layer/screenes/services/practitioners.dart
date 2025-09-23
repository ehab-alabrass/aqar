import 'package:aqar/features/lujain/presentaition_layer/screenes/services/practitioners_details.dart';
import 'package:aqar/features/profile/presentation/pages/login_screen.dart';
import 'package:aqar/features/services/presentation/pages/add_service_provider_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../../Bussnies_logic_layer/services/cubit.dart';
import '../../../Bussnies_logic_layer/services/states.dart';
import '../../../constants/colors.dart';
import '../../../constants/icons.dart';
import '../../../constants/letters.dart';
import '../../../responsive_ui/ui_component/info_widget.dart';
import '../../component/defult_container_listView.dart';
import '../../component/floatingActionButton.dart';
import '../../component/my_button.dart';
import '../../component/my_scaffold.dart';
import '../../component/my_text_form_field.dart';
import '../../component/navigat-to.dart';
import '../../component/showDialog.dart';
import 'add_practitioner1.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;

class Practitioners extends StatefulWidget {
  final cubit;
  final int? index;
  final int categoryId;

  Practitioners({this.cubit, this.index, key, required this.categoryId});

  @override
  State<Practitioners> createState() => _PractitionersState();
}

class _PractitionersState extends State<Practitioners> {
  var searchcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(
            alignment: Alignment.topRight,
            child: Text(
              widget.cubit.getServiceName(),
            )),
        leading: BackArrowIcon(context),
      ),
      floatingActionButton: Floating_ActionButton(OnPressed: () {
        if (di.obj<SharedPreferences>().getString('token') == null) {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => LoginScreen(null)));
        } else {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddServiceProviderScreen(categoryID: widget.categoryId),
              ));
        }
        // navigateTo(
        //     context, AddServiceProviderScreen(categoryID: widget.categoryId));
      }),
      body: body(context),
    );
  }

  Widget body(
    BuildContext context,
  ) {
    return InfoWidget(builder: (context, deviceinfo) {
      return SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: BlocProvider(
          create: (BuildContext context) =>
              ServiceCubit()..getallPractitioners(widget.index! + 1),
          child: BlocBuilder<ServiceCubit, ServiceState>(
            builder: (context, state) {
              print("widget.index${widget.index}");
              var cubit_1 = ServiceCubit.get(context);
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyTextFormField(
                    validator: () {},
                    hintText: "بحث",
                    prefixIcon: cubit_1.isSearching4Practitioners != true
                        ? IconButton(onPressed: () {}, icon: Icon(Icons.search))
                        : IconButton(
                            onPressed: () {
                              cubit_1.stopSearching4Practitioners();
                              searchcontroller.clear();
                            },
                            icon: Icon(Icons.clear)),
                    KeyboardType: TextInputType.name,
                    controller: searchcontroller,
                    onchange: (value) {
                      cubit_1.isSearching4Practitioners = true;
                      setState(() {
                        searchcontroller.addListener(() {
                          cubit_1.searchOfPractitioners(value);
                        });
                      });
                    },
                  ),
                  Conditional.single(
                    context: context,
                    conditionBuilder: (BuildContext context) =>
                        cubit_1.isSearching4Practitioners == false,
                    widgetBuilder: (BuildContext context) => Conditional.single(
                      context: context,
                      conditionBuilder: (BuildContext context) =>
                          cubit_1.practitioneModel == null,
                      widgetBuilder: (BuildContext context) {
                        return SizedBox(
                            width: double.infinity,
                            height: MediaQuery.of(context).size.height / 1.3.h,
                            child: Center(
                                child: CircularProgressIndicator(
                              color: AppColors.myGreen,
                            )));
                      },
                      fallbackBuilder: (BuildContext context) {
                        return SizedBox(
                          width: deviceinfo.screenWidth,
                          height: deviceinfo.screenHeight! / 1.3,
                          child: ListView.separated(
                            itemBuilder: (context, index) => InkWell(
                              onTap: () {
                                navigateTo(
                                    context,
                                    PractitionersDetails(
                                        cubit_1.practitioneModel!, index));
                              },
                              child: SizedBox(
                                width: deviceinfo.screenWidth,
                                height: deviceinfo.screenHeight! / 5,
                                child: DefultContainerListView(
                                  image: "assets/images/profile.png",
                                  onPressed_onimage: () {
                                    // cubit.setPractitionerDetails(index);
                                    navigateTo(
                                        context,
                                        PractitionersDetails(
                                            cubit_1.practitioneModel!, index));
                                  },
                                  text: cubit_1.practitioneModel!
                                      .serviceProviders[index].name,
                                  //cubit.practitioneModel.serviceProviders[index].name,
                                  widget: SizedBox(
                                    width: deviceinfo.localWidth! / 2,
                                    height: deviceinfo.localHeight! / 11,
                                    child: MyButton(
                                      text: 'اتصال',
                                      onPressed: () async {
                                        if (di
                                                .obj<SharedPreferences>()
                                                .getString("token") ==
                                            null) {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      LoginScreen(null)));
                                        } else {
                                          launchUrlString(
                                              'tel:${cubit_1.practitioneModel!.serviceProviders[index].contactInformation[0].mobileNumber}');
                                        }
                                      },
                                      color: AppColors.myGreen,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            separatorBuilder: (context, index) => SizedBox(
                              height: 2,
                            ),
                            itemCount: cubit_1
                                .practitioneModel!.serviceProviders.length,
                            //  cubit.practitioneModel.serviceProviders.length,
                          ),
                        );
                      },
                    ),
                    fallbackBuilder: (BuildContext context) {
                      return Conditional.single(
                        context: context,
                        conditionBuilder: (BuildContext context) =>
                            //1==0,
                            cubit_1.result != null,
                        widgetBuilder: (BuildContext context) {
                          return SizedBox(
                            width: deviceinfo.screenWidth,
                            height: deviceinfo.screenHeight! / 1.3,
                            child: ListView.separated(
                              itemBuilder: (context, index) => InkWell(
                                onTap: () {
                                  navigateTo(
                                      context,
                                      PractitionersDetails(
                                          cubit_1.practitioneModel!, index));
                                },
                                child: SizedBox(
                                  width: deviceinfo.screenWidth,
                                  height: deviceinfo.screenHeight! / 5,
                                  child: DefultContainerListView(
                                    image: "assets/images/profile.png",
                                    onPressed_onimage: () {
                                      // cubit.setPractitionerDetails(index);
                                      navigateTo(
                                          context,
                                          PractitionersDetails(
                                              cubit_1.practitioneModel!,
                                              index));
                                    },
                                    text: cubit_1.result![index],
                                    //cubit.practitioneMode.serviceProviders[index].name,
                                    widget: SizedBox(
                                      width: deviceinfo.localWidth! / 2,
                                      height: deviceinfo.localHeight! / 11,
                                      child: MyButton(
                                        text: 'اتصال',
                                        onPressed: () {
                                          showCustomDialog(
                                            context,
                                            CustomDialog(
                                              title: createAccountMessage,
                                              greenButtonTitle: "إنشاء حساب",
                                              blueButtonTitle: "تسجيل الدخول",
                                              greenButtonFunction: () {
                                                // navigateTo(context, SignUpOne());
                                              },
                                              blueButtonFunction: () {
                                                // navigateTo(context, SignUpTwo());
                                              },
                                            ),
                                          );
                                        },
                                        color: AppColors.myGreen,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              separatorBuilder: (context, index) => SizedBox(
                                height: 2,
                              ),
                              itemCount: cubit_1.result!.length,
                              //  cubit.practitioneModel.serviceProviders.length,
                            ),
                          );
                        },
                        fallbackBuilder: (BuildContext context) {
                          return SizedBox(
                              width: deviceinfo.screenWidth,
                              height: deviceinfo.screenHeight! / 1.3,
                              child: Center(
                                  child: Text(
                                "No Result",
                                style: TextStyle(
                                    color: AppColors.myGreen,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15),
                              )));
                        },
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ),
      );
    });
  }
}
