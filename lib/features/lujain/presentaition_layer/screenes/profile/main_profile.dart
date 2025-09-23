import 'package:aqar/features/lujain/Bussnies_logic_layer/profile/state.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/my_scaffold.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/navigat-to.dart';
import 'package:aqar/features/lujain/responsive_ui/ui_component/info_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../profile/data/data_sources/local/profile_local_data_source.dart';
import '../../../../profile/data/data_sources/remote/profile_remote_data_source.dart';
import '../../../../profile/data/repositories/profile_repository_impl.dart';
import '../../../../profile/domain/usecases/logout_use_case.dart';
import '../../../../profile/presentation/manager/cubits/loguot/logout_cubit.dart';
import '../../../Bussnies_logic_layer/profile/cubit.dart';
import '../../../constants/apis.dart';
import '../../../constants/colors.dart';
import '../../component/myOrderAndMyActiveService.dart';

// import '../myOrders/orderDetails.dart';
// import '../myProperty/propertyDetails.dart';
// import '../myServices/serviceDetails.dart';
import '../../component/myRow.dart';
import '../home.dart';
import '../notifications/notifications.dart';
import 'orderDetails.dart';
import '../myProperty/propertyDetails.dart';
import '../myServices/myServicesDetails.dart';
import 'main_drawer.dart';

class MainProfile extends StatelessWidget {
  const MainProfile({key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: const Align(
            alignment: Alignment.topRight, child: Text("الملف الشخصي")),
        leading: InkWell(
          child: Icon(
            Icons.menu_open,
            color: AppColors.myBlue,
          ),
          onTap: () {
            _scaffoldKey.currentState?.openDrawer();
          },
        ),
        actions: [
          BlocProvider(
            create: (_) => LogoutCubit(
                logoutUseCase: LogoutUseCase(
                    profileRepository: ProfileRepositoryImpl(
                        profileRemoteDataSource:
                            ProfileRemoteDataSourceWithDio(dio: Dio()),
                        profileLocalDataSource:
                            ProfileLocalDataSourceWithSharedPreferences()))),
            child: BlocConsumer<LogoutCubit, LogoutState>(
              listener: (context, state) {
                if (state is LogoutSuccess) {
                  Navigator.pushReplacement(
                      context, MaterialPageRoute(builder: (context) => Home()));
                }
              },
              builder: (context, state) {
                return IconButton(
                    onPressed: () {
                      context.read<LogoutCubit>().logout();
                    },
                    icon: (state is LogoutLoading)
                        ? const CircularProgressIndicator()
                        : Icon(
                            Icons.logout,
                            size: 20,
                            color: AppColors.myBlue,
                          ));
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 8, right: 8, top: 15),
            child: InkWell(
              onTap: () {
                navigateTo(context, Notifications());
              },
              child: isShowBadge
                  ? Badge(
                      label: Text('${isNotReadCount}'),
                      largeSize: 20,
                      textStyle: TextStyle(fontSize: 16),
                      child: Icon(Icons.notifications_active_outlined,
                          color: AppColors.myBlue),
                    )
                  : Icon(Icons.notifications_active_outlined,
                      color: AppColors.myBlue),
            ),
          ),
        ],
      ),
      drawer: MainDrawer(),
      body: body(),
    );
  }
}

Widget body() {
  return InfoWidget(builder: (context, deviceInfo) {
    return BlocProvider(
      create: (BuildContext context) => ProfileCubit()..getProfileInfo(),
      child: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          var cubit = ProfileCubit.get(context);
          if (state is LoadProfileInfoState) {
            return Center(
              child: CircularProgressIndicator(
                color: AppColors.myGreen,
              ),
            );
          }
          if (state is SuccessLoadProfileInfoState) {
            return Conditional.single(
              context: context,
              conditionBuilder: (context) => cubit.profileinfomodel != null,
              widgetBuilder: (context) => Column(
                textDirection: TextDirection.rtl,
                children: [
                  profileRow(deviceInfo, cubit),
                  Container(
                    width: deviceInfo.screenWidth! / 1.2.w,
                    height: deviceInfo.screenHeight! / 250.h,
                    color: AppColors.myGray,
                  ),
                  SizedBox(
                    width: deviceInfo.screenWidth,
                    height: deviceInfo.screenHeight! / 4.h,
                    child: Padding(
                      padding:
                          const EdgeInsets.only(left: 20, right: 27, top: 15),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text("طلبات العقارات الموافق عليها",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.myGreen,
                                  fontSize: deviceInfo.localWidth! / 30.sp)),
                          SizedBox(
                            width: deviceInfo.screenWidth,
                            height: deviceInfo.localHeight! / 6.h,
                            child: Directionality(
                              textDirection: TextDirection.rtl,
                              child: RefreshIndicator(
                                onRefresh: () => cubit.refresh(),
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: cubit.profileinfomodel!.user
                                      ?.myRequestsAccepted?.length,
                                  itemBuilder:
                                      (BuildContext context, int index) =>
                                          MyOrderAndMyActiveServiceContainer(
                                    text: cubit
                                        .profileinfomodel!
                                        .user!
                                        .myRequestsAccepted![index]
                                        .typePublication!
                                        .type,
                                    date: cubit.profileinfomodel!.user!
                                        .myRequestsAccepted![index].acceptDate
                                        .toString(),
                                    ontap: () {
                                      navigateTo(
                                          context,
                                          //PropertyDetails(item:cubit.profileinfomodel!.user.myRequestsAccepted[index],index: index,));
                                          PropertyOrdersDetails(
                                            orderindex: index,
                                            cubit: cubit,
                                          ));
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: deviceInfo.screenWidth,
                    height: deviceInfo.screenHeight! / 4.h,
                    child: Padding(
                      padding:
                          const EdgeInsets.only(left: 20, right: 27, top: 15),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text("خدماتي المتاحة في التطبيق",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.myGreen,
                                  fontSize: deviceInfo.localWidth! / 30.sp)),
                          SizedBox(
                            width: deviceInfo.localWidth,
                            height: deviceInfo.localHeight! / 6.h,
                            child: Directionality(
                              textDirection: TextDirection.rtl,
                              child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: cubit.profileinfomodel!.user!
                                      .myServices!.available!.length,
                                  itemBuilder:
                                      (BuildContext context, int index) =>
                                          MyOrderAndMyActiveServiceContainer(
                                            text: cubit
                                                .profileinfomodel!
                                                .user!
                                                .myServices!
                                                .available![index]
                                                .categoryService!
                                                .name,
                                            date: cubit
                                                .profileinfomodel!
                                                .user!
                                                .myServices!
                                                .available![index]
                                                .acceptDate
                                                .toString(),
                                            ontap: () {
                                              navigateTo(
                                                  context,
                                                  MyServiceDetails(
                                                    model: cubit
                                                        .profileinfomodel!
                                                        .user!
                                                        .myServices!
                                                        .available![index],
                                                    curruntindex: 0,
                                                  ));
                                            },
                                          )),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              fallbackBuilder: (context) => const Center(
                  child: Center(
                      child: CircularProgressIndicator(
                color: AppColors.myGreen,
              ))),
            );
          }
          return Center(
            child: Text("حدث خطأ ما يرجى تحديث الحالة"),
          );
        },
      ),
    );
  });
}

Widget profileRow(deviceInfo, cubit) => Container(
      width: deviceInfo.screenWidth,
      height: deviceInfo.screenHeight / 3.8.h,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          textDirection: TextDirection.rtl,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                child: Image.network(
                  cubit.profileinfomodel.user.imageProfile.url,
                  loadingBuilder: (BuildContext context, Widget child,
                      ImageChunkEvent? loadingProgress) {
                    if (loadingProgress == null) {
                      return child; // The image is fully loaded, display it
                    } else {
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    }
                  },
                  errorBuilder: (BuildContext context, Object error,
                      StackTrace? stackTrace) {
                    return Image.asset(
                        "assets/images/failimageLoad.PNG"); // Display the fallback image in case of error
                  },
                ),
                width: deviceInfo.localWidth / 8,
                height: deviceInfo.localHeight / 8,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(5),
              child: Column(
                textDirection: TextDirection.rtl,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyRow(
                    text_1: ":الاسم",
                    text_2:
                        " ${cubit.profileinfomodel.user.firstName} ${cubit.profileinfomodel.user.lastName}",
                  ),
                  MyRow(
                    text_1: ":الإيميل",
                    text_2: cubit.profileinfomodel.user.email,
                  ),
                  MyRow(
                    text_1: ":رقم الهاتف",
                    text_2: cubit.profileinfomodel.user.phone,
                  ),
                  MyRow(
                    text_1: ": المدينة",
                    text_2: cubit.profileinfomodel.user.address[1].value.name,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
