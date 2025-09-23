import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/constants/icons.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;
import 'package:aqar/features/lujain/presentaition_layer/component/myContainer.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/myRow.dart';
import 'package:aqar/features/lujain/presentaition_layer/screenes/specialPurchaseRequests/sendRequest.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../profile/presentation/pages/login_screen.dart';
import '../../../Bussnies_logic_layer/specialPurchaseRequests/cubit.dart';
import '../../../Bussnies_logic_layer/specialPurchaseRequests/states.dart';
import '../../../responsive_ui/ui_component/info_widget.dart';
import '../../component/floatingActionButton.dart';
import '../../component/myOrderAndMyActiveService.dart';
import '../../component/navigat-to.dart';
import '../../component/newContainer.dart';

class SpecialPurchaseRequests extends StatelessWidget {
  const SpecialPurchaseRequests({key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Align(
            alignment: Alignment.topRight, child: Text("طلبات الشراء الخاصة")),
        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: Floating_ActionButton(OnPressed: () {}),
        ),
      ),
      body: body(),
    );
  }
}

Widget body() {
  return InfoWidget(
    builder: (context, deviceInfo) {
      return BlocProvider(
        create: (BuildContext context) =>
            SpecialPurchaseRequestsCubit()..getSpecialPurchaseRequests(),
        child: BlocBuilder<SpecialPurchaseRequestsCubit,
            SpecialPurchaseRequestsState>(
          builder: (context, state) {
            var cubit = SpecialPurchaseRequestsCubit.get(context);
            return Conditional.single(
              context: context,
              conditionBuilder: (context) =>
                  cubit.specialPurchaseRequestsModel != null,
              widgetBuilder: (context) => SizedBox(
                width: deviceInfo.screenWidth!.w,
                height: deviceInfo.screenHeight!.h,
                child: ListView.separated(
                  itemBuilder: (context, index) => SpecialPurchaseRequestspost(
                    index,
                    deviceInfo,
                    cubit.specialPurchaseRequestsModel,
                    context,
                  ),
                  separatorBuilder: (context, index) => 10.verticalSpace,
                  itemCount: cubit.specialPurchaseRequestsModel!.data.length,
                ),
              ),
              fallbackBuilder: (context) => Center(
                  child: Center(
                      child: CircularProgressIndicator(
                color: AppColors.myGreen,
              ))),
            );
          },
        ),
      );
    },
  );
}

Widget SpecialPurchaseRequestspost(int dataindex, deviceInfo, model, context) =>
    NewContainer(
      icon: Icon(Icons.person),
      widget: Column(
        children: [
          Text("ابحث عن عقار بهذه المواصفات"),
          Container(
            color: Colors.grey,
            width: deviceInfo.localWidth! / 4.w,
            height: deviceInfo.localHeight! / 400.h,
          ),
        ],
      ),
      bodywidget: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          MyRow(
              text_1: ":نوع العقار",
              text_2: model.data[dataindex].categoryRealEstateType.type),
          MyRow(
              text_1: ":المساحة",
              text_2: model.data[dataindex].area.toString()),
          MyRow(
              text_1: ":السعر", text_2: model.data[dataindex].price.toString()),
          MyRow(
              text_1: ":الموقع",
              text_2:
                  "${model.data[dataindex].address[0].value.name},${model.data[dataindex].address[1].value.name},${model.data[dataindex].address[2].value.name}"),
          MyRow(
              text_1: ":نوع الملكية",
              text_2: model.data[dataindex].typeOwner.type),
          MyRow(
              text_1: ":مستوى الاكساء ",
              text_2: model.data[dataindex].claddingLevel.name),
          Conditional.single(
            context: context,
            conditionBuilder: (context) =>
                model.data[dataindex].room.length != 0,
            widgetBuilder: (context) => SizedBox(
              height: deviceInfo.localHeight! / 4.h,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Padding(
                      padding: const EdgeInsets.only(right: 8, left: 8),
                      child: MyRow(
                        text_1: ':عدد الغرف ',
                        text_2: model.data[dataindex].room.length.toString(),
                      )),
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: SizedBox(
                      height: deviceInfo.localHeight! / 6.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: model.data[dataindex].room.length,
                        itemBuilder: (BuildContext context, int index) =>
                            MyOrderAndMyActiveServiceContainer(
                          text: model.data[dataindex].room[index].type,
                          date: "",
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Conditional.single(
            context: context,
            conditionBuilder: (context) =>
                model.data[dataindex].direction.length != 0,
            widgetBuilder: (context) => SizedBox(
              height: deviceInfo.localHeight! / 4.h,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Padding(
                      padding: const EdgeInsets.only(right: 8, left: 8),
                      child: MyRow(
                        text_1: ':الاتجاهات ',
                        text_2:
                            model.data[dataindex].direction.length.toString(),
                      )),
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: SizedBox(
                      height: deviceInfo.localHeight! / 6.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: model.data[dataindex].direction.length,
                        itemBuilder: (BuildContext context, int index) =>
                            MyOrderAndMyActiveServiceContainer(
                          text: model.data[dataindex].direction[index].type,
                          date: "",
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Conditional.single(
            context: context,
            conditionBuilder: (context) =>
                model.data[dataindex].serviceAndVirtues.length != 0,
            widgetBuilder: (context) => SizedBox(
              height: deviceInfo.localHeight! / 4.h,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Padding(
                      padding: const EdgeInsets.only(right: 8, left: 8),
                      child: MyRow(
                        text_1: ':الميزات ',
                        text_2: model.data[dataindex].serviceAndVirtues.length
                            .toString(),
                      )),
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: SizedBox(
                      height: deviceInfo.localHeight! / 6.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount:
                            model.data[dataindex].serviceAndVirtues.length,
                        itemBuilder: (BuildContext context, int index) =>
                            MyOrderAndMyActiveServiceContainer(
                          text: model
                              .data[dataindex].serviceAndVirtues[index].type,
                          date: "",
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Center(
            child: Container(
              color: Colors.grey,
              width: deviceInfo.localWidth! / 2.5.w,
              height: deviceInfo.localHeight! / 400.h,
            ),
          ),
          5.verticalSpace,
          Align(
            alignment: Alignment.bottomLeft,
            child: InkWell(
                onTap: () async {
                  if (di.obj<SharedPreferences>().getString('token') == null) {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => LoginScreen(null)));
                  } else {
                    navigateTo(
                        context,
                        SendRequest(
                          model: model.data[dataindex],
                        ));
                  }
                },
                child: SendIcon(context)),
          )
        ],
      ),
    );
