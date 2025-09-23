import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/myRow.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/navigat-to.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/practitionerDetailesContainer.dart';
import 'package:aqar/features/lujain/presentaition_layer/screenes/myProperty/propertyDetails.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/myContainer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../Bussnies_logic_layer/myproperty/cubit.dart';
import '../../../Bussnies_logic_layer/myproperty/state.dart';
import '../../../constants/icons.dart';
import '../../../responsive_ui/ui_component/info_widget.dart';
import '../../component/defult_container_gridView.dart';
import '../../component/myContainer.dart';
import '../../component/my_scaffold.dart';

class MyProperty extends StatelessWidget {
  int? index;

  MyProperty({key, this.index});

  final GlobalKey<ScaffoldState> prpoertyscaffoldKey =
      GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(alignment: Alignment.topRight, child: Text("عقاراتي ")),
        leading: BackArrowIcon(context),
      ),
      body: body(index!),
    );
  }
}

Widget body(int index) {
  return InfoWidget(
    builder: (BuildContext context, deviceInfo) {
      return SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SizedBox(
          width: deviceInfo.screenWidth,
          height: deviceInfo.screenHeight,
          child: BlocProvider(
            create: (BuildContext context) =>
                PropertyCubit()..getCategories(index),
            child: BlocBuilder<PropertyCubit, PropertyState>(
              builder: (context, state) {
                var cubit = PropertyCubit.get(context);
                return Conditional.single(
                  context: context,
                  conditionBuilder: (context) =>
                      cubit.myPropertyCategoriesModel != null,
                  widgetBuilder: (context) => Column(
                    children: [
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: SizedBox(
                          width: deviceInfo.localWidth,
                          height: deviceInfo.localHeight! / 8,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: cubit.myPropertyCategoriesModel!
                                .allStatusProperty.length,
                            itemBuilder: (BuildContext context, int index) =>
                                orderType(context, cubit, deviceInfo, index),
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
                              // Padding(
                              //   padding: const EdgeInsets.only(left: 20,right: 20,),
                              //   child: Text("لديك${cubit.propertymodel!.allProperties.length} من العقارات",
                              //     style: TextStyle(color: Colors.black,
                              //         fontSize:deviceInfo.screenWidth!/20,
                              //         fontWeight: FontWeight.bold
                              //     ),),
                              // ),
                              Center(
                                child: SizedBox(
                                  width: deviceInfo.screenWidth! / 1,
                                  height: deviceInfo.screenHeight! / 1,
                                  child: RefreshIndicator(
                                    /////////////////////////////////////////////////////////////////
                                    onRefresh: () => cubit.refreshList(index),
                                    child: ListView.separated(
                                      itemBuilder:
                                          (BuildContext context, int index) =>
                                              propertyItem(context, cubit,
                                                  deviceInfo, index),
                                      separatorBuilder:
                                          (BuildContext context, int index) =>
                                              SizedBox(
                                        height: 20,
                                      ),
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

Widget orderType(
  context,
  cubit,
  deviceInfo,
  index,
) =>
    Padding(
      padding: const EdgeInsets.only(top: 5, bottom: 5),
      child: MyContainer(
        width: deviceInfo.localWidth / 5,
        height: deviceInfo.localHeight / 6,
        widget: Center(
          child: Align(
            alignment: Alignment.center,
            child: Text(
              cubit.myPropertyCategoriesModel.allStatusProperty[index].type,
              style: TextStyle(
                color: AppColors.myBlue,
                fontWeight: FontWeight.bold,
                fontSize: deviceInfo.localWidth! / 30.sp,
              ),
            ),
          ),
        ),
        ontap: () {
          // TextColor=cubit.ChangeTextColor(index);
          print("index${index}");
          cubit.results = cubit.ChangeIndexMyPropertyOrdersState(index);
        },
      ),
    );

Widget propertyItem(context, cubit, deviceInfo, index) => InkWell(
      onTap: () {
        int curruntindex = cubit.getCurruntIndex();
        navigateTo(
            context,
            PropertyDetails(
              item: cubit.results[index],
              cubit: cubit,
              index: index,
              curruntIndex: curruntindex,
            ));
      },
      child: PractitionerDetailesContainer(
        widget: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          textDirection: TextDirection.rtl,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: MyRow(
                text_1: ":رقم العقار",
                text_2: "${index + 1}",
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: MyRow(
                text_1: ":سعر العقار",
                text_2: cubit.results[index].price.toString(),
              ),
            ),
            Conditional.single(
              context: context,
              conditionBuilder: (context) => cubit.results[index] != 0,
              widgetBuilder: (context) => Padding(
                padding: const EdgeInsets.only(left: 8, right: 8),
                child: MyRow(
                    text_1: ":رقم التسلسلي",
                    text_2: cubit.results[index].serialNumber),
              ),
              fallbackBuilder: (context) => Text(""),
            ),
          ],
        ),
      ),
    );
