import 'package:aqar/features/lujain/presentaition_layer/screenes/home.dart';
import 'package:aqar/features/profile/data/data_sources/local/profile_local_data_source.dart';
import 'package:aqar/features/profile/data/data_sources/remote/profile_remote_data_source.dart';
import 'package:aqar/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:aqar/features/profile/domain/usecases/logout_use_case.dart';
import 'package:aqar/features/profile/presentation/manager/cubits/loguot/logout_cubit.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../constants/colors.dart';
import '../../../constants/icons.dart';
import '../../../constants/letters.dart';
import '../../../responsive_ui/ui_component/info_widget.dart';
import '../../component/myContainer.dart';
import '../../component/showDialog.dart';
import '../notifications/hiveObjects/message.dart';
import '../notifications/hiveObjects/myNotification.dart';

final GlobalKey<FormState> _settingKey = GlobalKey<FormState>();

class Settings extends StatelessWidget {
  const Settings({key});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _settingKey,
      child: Scaffold(
          appBar: AppBar(
            title: Align(
              alignment: Alignment.topRight,
              child: Text(
                "الإعدادات",
              ),
            ),
            leading: BackArrowIcon(context),
          ),
          body: body(context)),
    );
  }
}

Widget body(BuildContext context2) {
  return SingleChildScrollView(
    scrollDirection: Axis.vertical,
    child: InfoWidget(
      builder: (context, deviceInfo) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyContainer(
              widget: Text(
                "حذف الحساب",
                style: TextStyle(
                    color: AppColors.myBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: deviceInfo.screenWidth! / 17),
              ),
              icon: Icon(Icons.no_accounts),
              ontap: () {
                showDialog<bool>(
                    context: context,
                    builder: (context) {
                      return CustomDialog(
                        title: deleteAccountMessage,
                        blueButtonTitle: "اغلاق",
                        greenButtonTitle: "حذف",
                        greenButtonFunction: () {},
                        blueButtonFunction: () {
                          Navigator.of(context).pop();
                        },
                      );
                    });
              },
            ),
            MyContainer(
              widget: Text(
                "حذف كل الاشعارات",
                style: TextStyle(
                    color: AppColors.myBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: deviceInfo.screenWidth! / 17),
              ),
              icon: Icon(Icons.notification_important_outlined),
              ontap: () {
                showDialog<bool>(
                    context: context,
                    builder: (context) {
                      return CustomDialog(
                        title: deleteAllNotificationMessage,
                        blueButtonTitle: "اغلاق",
                        greenButtonTitle: "حذف",
                        greenButtonFunction: () {
                          removeAllNotificationsFromMyMessageBox();
                        },
                        blueButtonFunction: () {
                          Navigator.of(context).pop();
                        },
                      );
                    });
              },
            ),
            SizedBox(
              height: deviceInfo.screenHeight! / 7,
            )
          ],
        );
      },
    ),
  );
}
