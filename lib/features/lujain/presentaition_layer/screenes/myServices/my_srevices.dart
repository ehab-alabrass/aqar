import 'package:aqar/features/lujain/Bussnies_logic_layer/myServices/cubit.dart';
import 'package:aqar/features/lujain/Bussnies_logic_layer/myServices/states.dart';
import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/myRow.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/myContainer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/icons.dart';
import '../../../responsive_ui/ui_component/info_widget.dart';
import '../../component/navigat-to.dart';
import '../myProperty/propertyDetails.dart';
import 'myServicesDetails.dart';

class MyServices extends StatelessWidget {
  int? index;

  MyServices({key, this.index});

  final GlobalKey<ScaffoldState> MyServicesscaffoldKey =
      GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(alignment: Alignment.topRight, child: Text("خدماتي ")),
        leading: BackArrowIcon(context),
      ),
      body: body(index),
    );
  }
}

Widget body(index) {
  return InfoWidget(
    builder: (BuildContext context, deviceInfo) {
      return SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SizedBox(
          width: deviceInfo.screenWidth,
          height: deviceInfo.screenHeight,
          child: BlocProvider(
            create: (BuildContext context) =>
                MyServicesCubit()..getMyServices(index + 1),
            child: BlocBuilder<MyServicesCubit, MyServicesState>(
              builder: (context, state) {
                var cubit = MyServicesCubit.get(context);
                return Conditional.single(
                  context: context,
                  conditionBuilder: (context) => cubit.myServicesModel != null,
                  widgetBuilder: (context) => Column(
                    children: [
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: SizedBox(
                          width: deviceInfo.localWidth,
                          height: deviceInfo.localHeight! / 8,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: cubit.categories.length,
                            itemBuilder: (BuildContext context, int index) =>
                                myServiceType(
                                    context, cubit, deviceInfo, index),
                          ),
                        ),
                      ),
                      SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Conditional.single(
                          context: context,
                          conditionBuilder: (context) =>
                              cubit.results.isNotEmpty,
                          widgetBuilder: (context) => Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Center(
                                child: SizedBox(
                                  width: deviceInfo.screenWidth! / 1.w,
                                  height: deviceInfo.screenHeight! / 1.h,
                                  child: RefreshIndicator(
                                    onRefresh: () => cubit.refreshList(index),
                                    child: ListView.separated(
                                      itemBuilder:
                                          (BuildContext context, int index) =>
                                              myServiceItem(context, cubit,
                                                  deviceInfo, index),
                                      separatorBuilder:
                                          (BuildContext context, int index) =>
                                              20.verticalSpace,
                                      itemCount: cubit.results.length,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          fallbackBuilder: (context) => SizedBox(
                            width: deviceInfo.screenWidth,
                            height: deviceInfo.screenHeight! / 1.4,
                            child: Center(
                              child: Text(
                                "لايوجد طلبات من هذا النوع  \n يمكنك اضافة طلب من ايقونة\n الاضافة الموجودة بالاسفل  ",
                                style: TextStyle(
                                    color: AppColors.myBlue,
                                    fontSize: deviceInfo.screenWidth! / 20),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  fallbackBuilder: (context) => Center(
                      child: Center(
                          child: CircularProgressIndicator(
                    color: AppColors.myGreen,
                  ))),
                );
              },
            ),
          ),
        ),
      );
    },
  );
}

Widget myServiceType(
  context,
  cubit,
  deviceInfo,
  index,
) =>
    Padding(
      padding: const EdgeInsets.only(top: 5, bottom: 5),
      child: MyContainer(
        width: deviceInfo.localWidth / 6,
        height: deviceInfo.localHeight / 6,
        widget: Center(
          child: Text(
            cubit.categories[index],
            style: TextStyle(
              color: AppColors.myBlue,
              fontWeight: FontWeight.bold,
              fontSize: deviceInfo.localWidth! / 30.sp,
            ),
          ),
        ),
        ontap: () {
          // TextColor=cubit.ChangeTextColor(index);
          // print("index${index}");
          cubit.results = cubit.ChangeIndexMyServicesOrdersState(index);
        },
      ),
    );

Widget myServiceItem(context, cubit, deviceInfo, index) => MyContainer(
      height: deviceInfo.screenHeight / 5,
      ontap: () {
        int i = cubit.getcurruntindex();
        navigateTo(
          context,
          MyServiceDetails(model: cubit.results[index], curruntindex: i),
        );
      },
      widget: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        textDirection: TextDirection.rtl,
        children: [
          MyRow(
            text_1: ":الخدمة رقم",
            text_2: "${index + 1}",
          ),
          MyRow(
            text_1: ":نوع الخدمة",
            text_2: cubit.results[index].categoryService.name,
          ),
          MyRow(
            text_1: ":خدمتك متاحة في",
            text_2: cubit.results[index].address[0].value.name,
          ),
        ],
      ),
    );
