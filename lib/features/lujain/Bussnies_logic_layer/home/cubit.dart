import 'dart:developer';

import 'package:aqar/features/lujain/Bussnies_logic_layer/home/states.dart';
import 'package:aqar/features/lujain/presentaition_layer/screenes/services/all_services.dart';
import 'package:aqar/features/profile/presentation/pages/login_screen.dart';
import 'package:aqar/features/projects/presentation/pages/projects_home_screen.dart';
import 'package:aqar/features/properties/presentation/pages/properties_home_screen.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;
import 'package:shared_preferences/shared_preferences.dart';

import '../../constants/apis.dart';
import '../../constants/icons.dart';
import '../../presentaition_layer/screenes/myOrders/propertyOrder/editePropertyOrder.dart';
import '../../presentaition_layer/screenes/notifications/notifications.dart';
import '../../presentaition_layer/screenes/profile/main_profile.dart';
import '../../presentaition_layer/screenes/specialPurchaseRequests/specialPurchaseRequests.dart';
import '../../presentaition_layer/screenes/test.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(AppInitialState());

  static HomeCubit get(context) => BlocProvider.of(context);

  int curruntindex = 2;

  List<Widget> baritems(BuildContext context) => [
        isShowBadge
            ? Badge(
                label: Text('${isNotReadCount}'),
                largeSize: 20,
                textStyle: TextStyle(fontSize: 16),
                child: ProfileNavBarIcon(context),
              )
            : ProfileNavBarIcon(context),
        BuyRequestsNavBarIcon(context),
        HomeNavBarIcon(context),

        // NotificationNavBarIcon(context),
        ProjectsNavBarIcon(context),
        ServiceNavBarIcon(context),
      ];

  List<Widget> list_screens = [
    (di.obj<SharedPreferences>().getString("token") == null ||
            di.obj<SharedPreferences>().getString("token") == "")
        ? LoginScreen(null)
        : MainProfile(),
    SpecialPurchaseRequests(),
    // Test(),
    //EditePropertyOrder(),
    PropertiesHomeScreen(),
    ProjectsHomeScreen(),

    // Notifications(),
    AllServices(),
  ];

  void ChangeIndexNavBar(int index) {
    curruntindex = index;
    emit(ChangeIndexNavBarState());
  }
}
